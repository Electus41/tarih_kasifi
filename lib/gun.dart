import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'veri.dart';
import 'wiki.dart';
import 'sayfalar.dart';

/// Seçilen günde olanlar: seçme olaylar ve internetten gelen kayıtlar.
class GunSayfasi extends StatefulWidget {
  const GunSayfasi({super.key, required this.tarih, this.yil});
  final DateTime tarih;
  final int? yil;

  @override
  State<GunSayfasi> createState() => _GunSayfasiState();
}

class _GunSayfasiState extends State<GunSayfasi> {
  late DateTime tarih = DateTime(2024, widget.tarih.month, widget.tarih.day);
  late int? yil = widget.yil;
  Tur tur = Tur.olaylar;
  int adet = 8;
  late Future<List<WikiOlay>> istek = getir();

  Future<List<WikiOlay>> getir() => vikiGetir(tarih.month, tarih.day, tur);

  void degistir({DateTime? yeniTarih, Tur? yeniTur}) => setState(() {
        if (yeniTarih != null) {
          tarih = DateTime(2024, yeniTarih.month, yeniTarih.day);
          yil = null;
        }
        tur = yeniTur ?? tur;
        adet = 8;
        istek = getir();
      });

  Future<void> sec() async {
    final t = await showDatePicker(
      context: context,
      initialDate: tarih,
      firstDate: DateTime(2024),
      lastDate: DateTime(2024, 12, 31),
    );
    if (t != null) degistir(yeniTarih: t);
  }

  Widget internet() => FutureBuilder<List<WikiOlay>>(
        future: istek,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (s.hasError) {
            return Column(children: [
              const Text('Kayıtlar alınamadı. İnternetini kontrol et.'),
              TextButton(
                  onPressed: () => degistir(),
                  child: const Text('Tekrar dene')),
            ]);
          }
          final hepsi = s.data!.where((o) => uygunMu(o.metin)).toList();
          final ayni =
              hepsi.where((o) => yil != null && o.yil == yil).toList();
          final liste = ayni.isEmpty ? hepsi : ayni;
          return Column(children: [
            if (yil != null && ayni.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                    '$yil yılı için kayıt yok. Aynı günün diğer yılları:'),
              ),
            if (hepsi.isEmpty) const Text('Bu gün için kayıt bulunamadı.'),
            for (final o in liste.take(adet))
              Kart(
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 56,
                        child: Text(o.yil == null ? '' : yilYaz(o.yil!),
                            style: const TextStyle(
                                color: kBakir, fontWeight: FontWeight.w800)),
                      ),
                      Expanded(child: Text(o.metin)),
                    ]),
              ),
            if (liste.length > adet)
              OutlinedButton(
                  onPressed: () => setState(() => adet += 10),
                  child: Text('Daha fazla göster (${liste.length - adet})')),
          ]);
        },
      );

  @override
  Widget build(BuildContext context) {
    final kademe = Kapsam.of(context).kademe;
    final secme = olaylar
        .where((o) => o.gun == tarih.day && o.ay == tarih.month)
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Tarihte Bu Gün')),
      body: Govde(cocuklar: [
        Row(children: [
          IconButton(
              tooltip: 'Önceki gün',
              onPressed: () => degistir(
                  yeniTarih: tarih.subtract(const Duration(days: 1))),
              icon: const Icon(Icons.chevron_left)),
          Expanded(
            child: FilledButton.tonalIcon(
              onPressed: sec,
              icon: const Icon(Icons.calendar_month),
              label: Text('${tarih.day} ${aylar[tarih.month - 1]}'),
            ),
          ),
          IconButton(
              tooltip: 'Sonraki gün',
              onPressed: () =>
                  degistir(yeniTarih: tarih.add(const Duration(days: 1))),
              icon: const Icon(Icons.chevron_right)),
        ]),
        if (secme.isNotEmpty) const Baslik('Öne çıkanlar'),
        for (final o in secme) OlayKarti(olay: o),
        // İlkokulda internet kayıtları (süzülmemiş içerik) gösterilmez.
        if (kademe == 0) ...[
          if (secme.isEmpty) ...[
            const Baslik('Sıradaki yıl dönümü'),
            OlayKarti(olay: yaklasanOlay(tarih)),
          ],
        ] else ...[
          const Baslik('Tüm kayıtlar'),
          SegmentedButton<Tur>(
            segments: [
              for (final t in Tur.values)
                ButtonSegment(value: t, label: Text(t.ad)),
            ],
            selected: {tur},
            onSelectionChanged: (s) => degistir(yeniTur: s.first),
          ),
          const SizedBox(height: 12),
          internet(),
        ],
      ]),
    );
  }
}
