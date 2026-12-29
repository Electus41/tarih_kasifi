import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'ses.dart';
import 'kissa_veri.dart';
import 'derin_veri.dart';
import 'efekt.dart';
import 'oyun_ortak.dart';

export 'kissa_veri.dart';

const _ikonlar = [
  Icons.balance,
  Icons.fitness_center,
  Icons.favorite,
  Icons.lightbulb,
  Icons.verified,
  Icons.flag,
];
const _renkler = [kMurekkep, kBakir, kBakir, kHardal, kYesil, kMor];

class KissaSatiri extends StatelessWidget {
  const KissaSatiri({super.key, required this.kissa});
  final Kissa kissa;

  @override
  Widget build(BuildContext context) => Satir(
        baslik: kissa.baslik,
        alt: '${temalar[kissa.tema]} • ${kissa.tur}',
        ikon: _ikonlar[kissa.tema],
        renk: _renkler[kissa.tema],
        son: Kapsam.of(context).yildiz('k:${kissa.baslik}') > 0
            ? const Icon(Icons.check_circle, color: kYesil)
            : null,
        onTap: () => git(context, KissaDetay(kissa: kissa)),
      );
}

/// Dersi doğru bulunan kıssa sayısı.
int kissaSayisi(Durum d) =>
    kissalar.where((k) => d.yildiz('k:${k.baslik}') > 0).length;

class KissaSayfasi extends StatefulWidget {
  const KissaSayfasi({super.key});

  @override
  State<KissaSayfasi> createState() => _KissaSayfasiState();
}

class _KissaSayfasiState extends State<KissaSayfasi> {
  int? tema;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kıssalar')),
        body: Govde(cocuklar: [
          Aciklama('Oku, dersini bul, +5 puan kazan. '
              '${kissaSayisi(Kapsam.of(context))} / ${kissalar.length} kıssa tamam.'),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < temalar.length; i++)
              ChoiceChip(
                label: Text(temalar[i]),
                selected: tema == i,
                onSelected: (s) => setState(() => tema = s ? i : null),
              ),
          ]),
          const SizedBox(height: 12),
          for (final k in kissalar)
            if (tema == null || k.tema == tema) KissaSatiri(kissa: k),
        ]),
      );
}

class KissaDetay extends StatefulWidget {
  const KissaDetay({super.key, required this.kissa});
  final Kissa kissa;

  @override
  State<KissaDetay> createState() => _KissaDetayState();
}

class _KissaDetayState extends State<KissaDetay> {
  Kissa get kissa => widget.kissa;
  String? secim;

  /// Kıssanın dersi ve başka temalardan iki ders.
  late final secenekler = [
    kissa.ders,
    ...([
      for (final k in kissalar)
        if (k.tema != kissa.tema) k.ders
    ]..shuffle())
        .take(2),
  ]..shuffle();

  void cevapla(String y) {
    final d = Kapsam.of(context);
    final bildi = y == kissa.ders;
    cevapSesi(context, bildi);
    // Puan her kıssadan bir kez kazanılır.
    if (bildi && d.yildiz('k:${kissa.baslik}') == 0) {
      d
        ..yildizKaydet('k:${kissa.baslik}', 1)
        ..puanEkle(5);
    }
    setState(() => secim = y);
  }

  @override
  Widget build(BuildContext context) {
    final sirada = kissalar[(kissalar.indexOf(kissa) + 1) % kissalar.length];
    final buyuk = Kapsam.of(context).kademe == 0;
    return Scaffold(
      appBar: AppBar(title: const Text('Kıssa')),
      body: Govde(cocuklar: [
        DetayBasligi(
            ikon: _ikonlar[kissa.tema],
            renk: _renkler[kissa.tema],
            baslik: kissa.baslik,
            alt: kissa.tur),
        Kart(
            child: Text(kissa.metin,
                style: TextStyle(fontSize: buyuk ? 19 : 17, height: 1.6))),
        SesDugmesi(kissa.metin),
        const Baslik('Bu kıssanın dersi hangisi?'),
        for (final y in secenekler)
          Secenek(y,
              sonuc: isaret(y, secim, kissa.ders),
              onTap: secim == null ? () => cevapla(y) : null),
        const Baslik('Sen ne düşünüyorsun?'),
        Text(kissa.soru, style: const TextStyle(fontSize: 17, height: 1.5)),
        if (Kapsam.of(context).kademe == 2) ...[
          const Baslik('Kaynağı sorgula'),
          Text(kaynakSorusu(kissa.tur),
              style: const TextStyle(fontSize: 17, height: 1.5)),
        ],
        const SizedBox(height: 18),
        FilledButton(
          onPressed: () => Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (_) => KissaDetay(kissa: sirada))),
          child: const Text('Sıradaki kıssa'),
        ),
      ]),
    );
  }
}
