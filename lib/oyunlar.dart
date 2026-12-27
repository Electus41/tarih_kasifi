import 'package:flutter/material.dart';
import 'ortak.dart';
import 'veri.dart';

class BulmacaSayfasi extends StatelessWidget {
  const BulmacaSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ustBar('Yıl Bulmacası', durum),
        body: ListenableBuilder(
          listenable: durum,
          builder: (context, _) {
            if (durum.soru >= olaylar.length) {
              return sayfa([
                Text('Tebrikler! Puanın: ${durum.puan}'),
                const SizedBox(height: 12),
                FilledButton(
                    onPressed: durum.bastan, child: const Text('Baştan oyna')),
              ]);
            }
            final o = olaylar[durum.soru];
            final secenekler = [o.yil, ...o.yanlislar]..sort();
            return sayfa([
              Text('${o.baslik}: hangi yıl?',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              for (final y in secenekler)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: OutlinedButton(
                    onPressed:
                        durum.secim != null ? null : () => durum.cevapla(y),
                    child: Text('$y'),
                  ),
                ),
              if (durum.secim != null) ...[
                Text(durum.secim == o.yil
                    ? 'Doğru, +10 puan!'
                    : 'Doğru cevap: ${o.yil}'),
                const SizedBox(height: 8),
                FilledButton(
                    onPressed: durum.sonraki, child: const Text('Devam et')),
              ],
            ]);
          },
        ),
      );
}

const eslesmeler = {
  'Fatih Sultan Mehmet': 'İstanbul’un Fethi',
  'Alp Arslan': 'Malazgirt',
  'Mimar Sinan': 'Selimiye Camii',
  'Mehmet Akif': 'İstiklal Marşı',
};

class EslestirmeOyunu extends StatefulWidget {
  const EslestirmeOyunu({super.key, required this.durum});
  final Durum durum;

  @override
  State<EslestirmeOyunu> createState() => _EslestirmeOyunuState();
}

class _EslestirmeOyunuState extends State<EslestirmeOyunu> {
  final sagdakiler = eslesmeler.values.toList()..shuffle();
  final bulunan = <String>{};
  String? kisi;
  String mesaj = 'Önce bir kişi, sonra eşini seç.';

  void sec(String eser) {
    if (kisi == null) return;
    setState(() {
      if (eslesmeler[kisi] == eser) {
        bulunan.add(kisi!);
        mesaj = 'Doğru!';
        if (bulunan.length == eslesmeler.length) {
          widget.durum.puanEkle(20);
          mesaj = 'Hepsini buldun, +20 puan!';
        }
      } else {
        mesaj = 'Tekrar dene.';
      }
      kisi = null;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ustBar('Eşleştirme', widget.durum),
        body: sayfa([
          Text(mesaj),
          baslikYazi('Kişiler'),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final k in eslesmeler.keys)
              ChoiceChip(
                label: Text(k),
                selected: kisi == k,
                onSelected: bulunan.contains(k)
                    ? null
                    : (_) => setState(() => kisi = k),
              ),
          ]),
          baslikYazi('Eserler ve olaylar'),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final e in sagdakiler)
              ActionChip(
                label: Text(e),
                onPressed: bulunan.any((k) => eslesmeler[k] == e)
                    ? null
                    : () => sec(e),
              ),
          ]),
        ]),
      );
}

const siralanacak = [
  'Malazgirt Zaferi',
  'İstanbul’un Fethi',
  'TBMM’nin açılışı',
  'Cumhuriyet’in ilanı',
];

class SiralamaOyunu extends StatefulWidget {
  const SiralamaOyunu({super.key, required this.durum});
  final Durum durum;

  @override
  State<SiralamaOyunu> createState() => _SiralamaOyunuState();
}

class _SiralamaOyunuState extends State<SiralamaOyunu> {
  final karisik = [...siralanacak]..shuffle();
  int sira = 0;
  String mesaj = 'En eski olaydan başlayarak dokun.';

  void sec(String s) => setState(() {
        if (siralanacak[sira] != s) {
          mesaj = 'Daha eski bir olay var.';
          return;
        }
        sira++;
        mesaj = 'Doğru, sıradaki?';
        if (sira == siralanacak.length) {
          widget.durum.puanEkle(20);
          mesaj = 'Zaman çizgisi tamam, +20 puan!';
        }
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ustBar('Zaman Sıralama', widget.durum),
        body: sayfa([
          Text(mesaj),
          const SizedBox(height: 12),
          for (final s in karisik)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: OutlinedButton(
                onPressed:
                    siralanacak.indexOf(s) < sira ? null : () => sec(s),
                child: Text(s),
              ),
            ),
        ]),
      );
}

const kelimeler = [
  ('MÜZE', 'Tarihî eserlerin sergilendiği yer'),
  ('SİNAN', 'Selimiye’nin mimarı'),
  ('MECLİS', '1920’de Ankara’da açıldı'),
  ('FETİH', '1453’te İstanbul’da yaşandı'),
];

class KelimeOyunu extends StatefulWidget {
  const KelimeOyunu({super.key, required this.durum});
  final Durum durum;

  @override
  State<KelimeOyunu> createState() => _KelimeOyunuState();
}

class _KelimeOyunuState extends State<KelimeOyunu> {
  int no = 0;
  late List<String> harfler = karistir();
  final secilen = <int>[];

  List<String> karistir() => kelimeler[no].$1.split('')..shuffle();
  String get yazilan => secilen.map((i) => harfler[i]).join();

  void harfSec(int i) {
    setState(() => secilen.add(i));
    if (yazilan == kelimeler[no].$1) widget.durum.puanEkle(10);
  }

  @override
  Widget build(BuildContext context) {
    final dogru = yazilan == kelimeler[no].$1;
    return Scaffold(
      appBar: ustBar('Kelime Bulmaca', widget.durum),
      body: sayfa([
        Text('İpucu: ${kelimeler[no].$2}'),
        const SizedBox(height: 16),
        Text(yazilan.isEmpty ? '...' : yazilan,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 30, letterSpacing: 6)),
        const SizedBox(height: 16),
        Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
          for (var i = 0; i < harfler.length; i++)
            ActionChip(
              label: Text(harfler[i]),
              onPressed: secilen.contains(i) ? null : () => harfSec(i),
            ),
        ]),
        const SizedBox(height: 16),
        if (dogru) const Text('Doğru, +10 puan!'),
        if (!dogru)
          TextButton(
              onPressed: () => setState(secilen.clear),
              child: const Text('Temizle')),
        if (dogru && no < kelimeler.length - 1)
          FilledButton(
            onPressed: () => setState(() {
              no++;
              secilen.clear();
              harfler = karistir();
            }),
            child: const Text('Sonraki kelime'),
          ),
      ]),
    );
  }
}

const resimler = {
  'kale': Icons.castle,
  'gemi': Icons.sailing,
  'dag': Icons.terrain,
  'bayrak': Icons.flag,
  'yol': Icons.route,
  'meclis': Icons.account_balance,
  'cocuk': Icons.child_care,
};

class HikayeSayfasi extends StatefulWidget {
  const HikayeSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  State<HikayeSayfasi> createState() => _HikayeSayfasiState();
}

class _HikayeSayfasiState extends State<HikayeSayfasi> {
  int h = 0, sahne = 0;

  @override
  Widget build(BuildContext context) {
    final s = hikayeler[h].sahneler[sahne];
    return Scaffold(
      appBar: ustBar('Canlı Hikâyeler', widget.durum),
      body: sayfa([
        Wrap(spacing: 8, children: [
          for (var i = 0; i < hikayeler.length; i++)
            ChoiceChip(
              label: Text(hikayeler[i].baslik),
              selected: h == i,
              onSelected: (_) => setState(() {
                h = i;
                sahne = 0;
              }),
            ),
        ]),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          transitionBuilder: (c, a) => FadeTransition(
              opacity: a, child: ScaleTransition(scale: a, child: c)),
          child: Container(
            key: ValueKey('$h-$sahne'),
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
                color: kKart, borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              Icon(resimler[s.$1], size: 120, color: kVurgu),
              const SizedBox(height: 20),
              Text(s.$2,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18)),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => setState(
              () => sahne = (sahne + 1) % hikayeler[h].sahneler.length),
          child: Text(sahne == hikayeler[h].sahneler.length - 1
              ? 'Baştan izle'
              : 'Sonraki sahne'),
        ),
      ]),
    );
  }
}
