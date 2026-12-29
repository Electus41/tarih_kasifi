import 'dart:math';
import 'package:flutter/material.dart';
import 'canli_oyunlar.dart';
import 'karar.dart';
import 'durum.dart';
import 'ortak.dart';
import 'veri.dart';
import 'yeni_oyunlar.dart';

class OyunEkrani extends StatelessWidget {
  const OyunEkrani({super.key});

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('Oyunlar'),
        for (final (ad, alt, ikon, renk, Widget hedef) in const [
          ('Zaman Yolculuğu', '12 durak, yıldız topla, çağları aç',
              Icons.rocket_launch, kMor, YolculukSayfasi()),
          ('Kararı Sen Ver', 'Tarihin yerine sen seç', Icons.alt_route,
              kYesil, KararSayfasi()),
          ('Yıldırım Turu', '60 saniyede kaç soru bilirsin?', Icons.bolt,
              kBakir, YildirimOyunu()),
          ('Hafıza Kartları', 'Kişiyi eseriyle eşleştir', Icons.psychology,
              kMor, HafizaOyunu()),
          ('Tarih Dedektifi', 'İpuçlarından dosyayı çöz', Icons.search,
              kYesil, DedektifOyunu()),
          ('Kronoloji Kartları', 'Kartları yerine koy, rekor kır',
              Icons.style, kBakir, KronolojiOyunu()),
          ('Düello', 'Aynı telefonda iki kişi yarış', Icons.sports_kabaddi,
              kMurekkep, DuelloOyunu()),
        ])
          Kart(
            renk: renk,
            onTap: () => git(context, hedef),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                Icon(ikon, size: 44, color: Colors.white),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ad,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w900)),
                        Text(alt,
                            style: const TextStyle(color: Colors.white)),
                      ]),
                ),
              ]),
            ),
          ),
        const Baslik('Hızlı oyunlar'),
        for (final (ad, alt, ikon, renk, Widget hedef) in const [
          ('Bilgi Yarışması', '10 soruluk tur', Icons.emoji_events, kBakir,
              YarismaOyunu()),
          ('Hangi Yıl?', 'Olayın yılını bul', Icons.event, kYesil, YilOyunu()),
          ('Zaman Sıralama', 'Eskiden yeniye diz', Icons.swap_vert, kMurekkep,
              SiralamaOyunu()),
          ('Eşleştirme', 'Kişiyi eseriyle buluştur', Icons.join_inner, kMor,
              EslestirmeOyunu()),
          ('Kelime Kur', 'Harflerden kelimeyi bul', Icons.abc, kAltin,
              KelimeOyunu()),
        ])
          Satir(
              baslik: ad,
              alt: alt,
              ikon: ikon,
              renk: renk,
              onTap: () => git(context, hedef)),
      ]);
}

Widget _oyunSayfasi(String baslik, List<Widget> cocuklar) => Scaffold(
      appBar: AppBar(title: Text(baslik)),
      body: Govde(cocuklar: cocuklar),
    );

Widget _secenek(String yazi, VoidCallback? sec, [Color? renk]) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: renk?.withValues(alpha: 0.2) ?? Colors.white,
          disabledForegroundColor: kMurekkep,
          minimumSize: const Size.fromHeight(52),
        ),
        onPressed: sec,
        child: Text(yazi, textAlign: TextAlign.center),
      ),
    );

/// Dört seçenekli tur; doğru cevap 10 puan.
class _Tur extends StatefulWidget {
  const _Tur({required this.baslik, required this.hazirla});
  final String baslik;
  final List<({String soru, String dogru, List<String> secenekler})> Function()
      hazirla;

  @override
  State<_Tur> createState() => _TurState();
}

class _TurState extends State<_Tur> {
  late var liste = widget.hazirla();
  int no = 0, dogruSayisi = 0;
  String? secim;

  @override
  Widget build(BuildContext context) {
    if (no >= liste.length) {
      return _oyunSayfasi(widget.baslik, [
        const Icon(Icons.emoji_events, size: 90, color: kAltin),
        Text('$dogruSayisi / ${liste.length} doğru',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => setState(() {
            liste = widget.hazirla();
            no = 0;
            dogruSayisi = 0;
            secim = null;
          }),
          child: const Text('Yeni tur'),
        ),
      ]);
    }
    final s = liste[no];
    return _oyunSayfasi(widget.baslik, [
      LinearProgressIndicator(value: no / liste.length, color: kBakir),
      const SizedBox(height: 8),
      Text('Soru ${no + 1} / ${liste.length}',
          style: const TextStyle(color: kSoluk)),
      const SizedBox(height: 10),
      Kart(
          child: Text(s.soru,
              style:
                  const TextStyle(fontSize: 19, fontWeight: FontWeight.w700))),
      for (final y in s.secenekler)
        _secenek(
          y,
          secim != null
              ? null
              : () {
                  if (y == s.dogru) {
                    dogruSayisi++;
                    Kapsam.of(context).puanEkle(10);
                  }
                  setState(() => secim = y);
                },
          secim == null
              ? null
              : y == s.dogru
                  ? kYesil
                  : y == secim
                      ? kBakir
                      : null,
        ),
      if (secim != null)
        FilledButton(
          onPressed: () => setState(() {
            no++;
            secim = null;
          }),
          child: const Text('Devam et'),
        ),
    ]);
  }
}

class YarismaOyunu extends StatelessWidget {
  const YarismaOyunu({super.key});

  @override
  Widget build(BuildContext context) => _Tur(
        baslik: 'Bilgi Yarışması',
        hazirla: () => [
          for (final s in ([...sorular]..shuffle()).take(10))
            (soru: s.soru, dogru: s.dogru, secenekler: s.secenekler..shuffle()),
        ],
      );
}

class YilOyunu extends StatelessWidget {
  const YilOyunu({super.key});

  @override
  Widget build(BuildContext context) => _Tur(
        baslik: 'Hangi Yıl?',
        hazirla: () {
          final r = Random();
          final havuz = olaylar.where((o) => o.yil > 1000 && o.yil < 1995).toList()
            ..shuffle(r);
          return [
            for (final o in havuz.take(8))
              (
                soru: '${o.baslik}: hangi yıl?',
                dogru: '${o.yil}',
                secenekler: [
                  '${o.yil}',
                  '${o.yil - 2 - r.nextInt(12)}',
                  '${o.yil + 2 + r.nextInt(12)}',
                  '${o.yil - 20 - r.nextInt(30)}',
                ]..sort(),
              ),
          ];
        },
      );
}

/// Farklı yıllardan dört olay seçer.
List<Olay> siralamaSec() {
  final sonuc = <Olay>[];
  for (final o in [...olaylar]..shuffle()) {
    if (sonuc.every((x) => x.yil != o.yil)) sonuc.add(o);
    if (sonuc.length == 4) break;
  }
  return sonuc;
}

class SiralamaOyunu extends StatefulWidget {
  const SiralamaOyunu({super.key});

  @override
  State<SiralamaOyunu> createState() => _SiralamaOyunuState();
}

class _SiralamaOyunuState extends State<SiralamaOyunu> {
  List<Olay> karisik = siralamaSec();
  int sira = 0;
  String mesaj = 'En eski olaydan başlayarak dokun.';

  @override
  Widget build(BuildContext context) {
    final dogruSira = [...karisik]..sort((a, b) => a.yil.compareTo(b.yil));
    return _oyunSayfasi('Zaman Sıralama', [
      Text(mesaj),
      const SizedBox(height: 12),
      for (final o in karisik)
        _secenek(
          dogruSira.indexOf(o) < sira ? '${o.baslik} (${o.tarih})' : o.baslik,
          dogruSira.indexOf(o) < sira
              ? null
              : () {
                  if (dogruSira[sira] != o) {
                    setState(() => mesaj = 'Daha eski bir olay var.');
                    return;
                  }
                  sira++;
                  if (sira == 4) Kapsam.of(context).puanEkle(20);
                  setState(() => mesaj = sira == 4
                      ? 'Zaman çizgisi tamam, +20 puan!'
                      : 'Doğru, sıradaki?');
                },
          dogruSira.indexOf(o) < sira ? kYesil : null,
        ),
      if (sira == 4)
        FilledButton(
          onPressed: () => setState(() {
            karisik = siralamaSec();
            sira = 0;
            mesaj = 'En eski olaydan başlayarak dokun.';
          }),
          child: const Text('Yeni tur'),
        ),
    ]);
  }
}

const eslesmeler = {
  'Fatih Sultan Mehmet': 'İstanbul’un Fethi',
  'Alp Arslan': 'Malazgirt',
  'Mimar Sinan': 'Selimiye Camii',
  'Mehmet Akif': 'İstiklal Marşı',
  'Piri Reis': 'Dünya Haritası',
  'Evliya Çelebi': 'Seyahatname',
};

class EslestirmeOyunu extends StatefulWidget {
  const EslestirmeOyunu({super.key});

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
    if (eslesmeler[kisi] == eser) {
      bulunan.add(kisi!);
      mesaj = 'Doğru!';
      if (bulunan.length == eslesmeler.length) {
        Kapsam.of(context).puanEkle(20);
        mesaj = 'Hepsini buldun, +20 puan!';
      }
    } else {
      mesaj = 'Tekrar dene.';
    }
    setState(() => kisi = null);
  }

  @override
  Widget build(BuildContext context) => _oyunSayfasi('Eşleştirme', [
        Text(mesaj),
        const Baslik('Kişiler'),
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
        const Baslik('Eserler ve olaylar'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final e in sagdakiler)
            ActionChip(
              label: Text(e),
              onPressed: bulunan.any((k) => eslesmeler[k] == e)
                  ? null
                  : () => sec(e),
            ),
        ]),
      ]);
}

const kelimeler = [
  ('MÜZE', 'Tarihî eserlerin sergilendiği yer'),
  ('SİNAN', 'Selimiye’nin mimarı'),
  ('MECLİS', '1920’de Ankara’da açıldı'),
  ('FETİH', '1453’te İstanbul’da yaşandı'),
  ('TABLET', 'Sümerlerin üzerine yazı yazdığı kil parça'),
  ('KERVAN', 'İpek Yolu’nda birlikte yol alan topluluk'),
  ('FERMAN', 'Padişahın yazılı buyruğu'),
  ('HARİTA', 'Piri Reis’in ünlü çalışması'),
];

class KelimeOyunu extends StatefulWidget {
  const KelimeOyunu({super.key});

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
    if (yazilan == kelimeler[no].$1) Kapsam.of(context).puanEkle(10);
  }

  @override
  Widget build(BuildContext context) {
    final dogru = yazilan == kelimeler[no].$1;
    return _oyunSayfasi('Kelime Kur', [
      Kart(child: Text('İpucu: ${kelimeler[no].$2}')),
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
      if (dogru) ...[
        const Text('Doğru, +10 puan!', textAlign: TextAlign.center),
        FilledButton(
          onPressed: () => setState(() {
            no = (no + 1) % kelimeler.length;
            secilen.clear();
            harfler = karistir();
          }),
          child: const Text('Sonraki kelime'),
        ),
      ] else
        TextButton(
            onPressed: () => setState(secilen.clear),
            child: const Text('Temizle')),
    ]);
  }
}
