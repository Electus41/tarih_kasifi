import 'dart:math';
import 'package:flutter/material.dart';
import 'canli_oyunlar.dart';
import 'kademe_veri.dart';
import 'gorev_parcalari.dart';
import 'karar.dart';
import 'kelime.dart';
import 'zaman_makinesi.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'veri.dart';
import 'yarisma.dart';
import 'yeni_oyunlar.dart';

class OyunEkrani extends StatelessWidget {
  const OyunEkrani({super.key});

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('Oyunlar'),
        Aciklama('Sorular ve zorluk ${kademeler[Kapsam.of(context).kademe]} '
            'düzeyine göre gelir.'),
        Izgara(const [
          ('Zaman Yolculuğu', '12 durak, yıldız topla, çağları aç',
              Icons.rocket_launch, kMor, YolculukSayfasi()),
          ('Kararı Sen Ver', 'Tarihin yerine sen seç', Icons.alt_route,
              kYesil, KararSayfasi()),
          ('Zaman Makinesi', 'Eşyayı çağına gönder', Icons.hourglass_top,
              kMurekkep, ZamanMakinesi()),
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
        ]),
        const Baslik('Hızlı oyunlar'),
        Izgara(const [
          ('Bilgi Yarışması', '12 soru, 3 can, jokerler', Icons.emoji_events, kBakir,
              YarismaOyunu()),
          ('Hangi Yıl?', 'Olayın yılını bul', Icons.event, kYesil, YilOyunu()),
          ('Zaman Sıralama', 'Eskiden yeniye diz', Icons.swap_vert, kMurekkep,
              SiralamaOyunu()),
          ('Eşleştirme', 'Kişiyi eseriyle buluştur', Icons.join_inner, kMor,
              EslestirmeOyunu()),
          ('Kelime Kur', 'Harflerden kelimeyi bul', Icons.abc, kHardal,
              KelimeOyunu()),
        ]),
      ]);
}

/// Dört seçenekli tur; doğru cevap 10 puan.
class _Tur extends StatefulWidget {
  const _Tur({required this.baslik, required this.hazirla});
  final String baslik;
  final List<({String soru, String dogru, List<String> secenekler})>
      Function(int kademe) hazirla;

  @override
  State<_Tur> createState() => _TurState();
}

class _TurState extends State<_Tur> {
  late var liste = widget.hazirla(Kapsam.of(context).kademe);
  int no = 0, dogruSayisi = 0;
  String? secim;

  @override
  Widget build(BuildContext context) {
    if (no >= liste.length) {
      return oyunSayfasi(widget.baslik, [
        Sonuc('$dogruSayisi / ${liste.length} doğru',
            basari: dogruSayisi * 2 >= liste.length),
        FilledButton(
          onPressed: () => setState(() {
            liste = widget.hazirla(Kapsam.of(context).kademe);
            no = 0;
            dogruSayisi = 0;
            secim = null;
          }),
          child: const Text('Yeni tur'),
        ),
      ]);
    }
    final s = liste[no];
    return oyunSayfasi(widget.baslik, [
      OyunDurumu(
          sol: 'Soru ${no + 1} / ${liste.length}',
          sag: '$dogruSayisi doğru',
          oran: no / liste.length),
      SoruKarti(s.soru),
      for (final y in s.secenekler)
        Secenek(
          y,
          sonuc: isaret(y, secim, s.dogru),
          onTap: secim != null
              ? null
              : () {
                  cevapSesi(context, y == s.dogru);
                  if (y == s.dogru) {
                    dogruSayisi++;
                    Kapsam.of(context).puanEkle(10);
                  }
                  setState(() => secim = y);
                },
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

/// İlkokul: aralarında en az yüz yıl olan iki olaydan hangisi önce?
List<({String soru, String dogru, List<String> secenekler})> _oncekiOlay() {
  final havuz = olaylar.where((o) => kolayOlaylar.contains(o.baslik)).toList();
  return [
    for (var i = 0; i < 8; i++)
      () {
        havuz.shuffle();
        final a = havuz.first;
        final b = havuz.firstWhere((o) => (o.yil - a.yil).abs() >= 100);
        return (
          soru: 'Hangisi daha önce oldu?',
          dogru: a.yil < b.yil ? a.baslik : b.baslik,
          secenekler: [a.baslik, b.baslik],
        );
      }(),
  ];
}

/// Ortaokulda yıllar birbirinden uzak, lisede çok yakındır.
List<({String soru, String dogru, List<String> secenekler})> _yilSorulari(
    int kademe) {
  final r = Random();
  final havuz = olaylar.where((o) => o.yil > 1000 && o.yil < 1995).toList()
    ..shuffle(r);
  return [
    for (final o in havuz.take(kademe == 2 ? 12 : 8))
      (
        soru: '${o.baslik}: hangi yıl?',
        dogru: '${o.yil}',
        secenekler: kademe == 2
            ? ([
                '${o.yil}',
                '${o.yil - 1 - r.nextInt(3)}',
                '${o.yil + 1 + r.nextInt(3)}',
                '${o.yil + 5 + r.nextInt(5)}',
              ]..sort())
            : ([
                '${o.yil}',
                '${o.yil - 2 - r.nextInt(12)}',
                '${o.yil + 2 + r.nextInt(12)}',
                '${o.yil - 20 - r.nextInt(30)}',
              ]..sort()),
      ),
  ];
}

class YilOyunu extends StatelessWidget {
  const YilOyunu({super.key});

  @override
  Widget build(BuildContext context) => _Tur(
        baslik: 'Hangi Yıl?',
        hazirla: (kademe) => kademe == 0 ? _oncekiOlay() : _yilSorulari(kademe),
      );
}

/// Yılları farklı olaylar: ilkokulda 3 tanıdık olay, ortaokulda 4 olay,
/// lisede aynı çağdan 5 olay.
List<Olay> siralamaSec([int kademe = 1]) {
  if (kademe == 2) return cagOlaylari(Random().nextInt(caglar.length), 2);
  final sonuc = <Olay>[];
  for (final o in [...olaylar]..shuffle()) {
    if (kademe == 0 && !kolayOlaylar.contains(o.baslik)) continue;
    if (sonuc.every((x) => x.yil != o.yil)) sonuc.add(o);
    if (sonuc.length == 3 + kademe) break;
  }
  return sonuc;
}

class SiralamaOyunu extends StatefulWidget {
  const SiralamaOyunu({super.key});

  @override
  State<SiralamaOyunu> createState() => _SiralamaOyunuState();
}

class _SiralamaOyunuState extends State<SiralamaOyunu> {
  late List<Olay> karisik = siralamaSec(Kapsam.of(context).kademe);
  int sira = 0;
  String mesaj = 'En eski olaydan başlayarak dokun.';

  @override
  Widget build(BuildContext context) {
    final dogruSira = [...karisik]..sort((a, b) => a.yil.compareTo(b.yil));
    return oyunSayfasi('Zaman Sıralama', [
      Aciklama(mesaj),
      for (final o in karisik)
        Secenek(
          dogruSira.indexOf(o) < sira ? '${o.baslik} (${o.tarih})' : o.baslik,
          sonuc: dogruSira.indexOf(o) < sira ? true : null,
          onTap: dogruSira.indexOf(o) < sira
              ? null
              : () {
                  cevapSesi(context, dogruSira[sira] == o);
                  if (dogruSira[sira] != o) {
                    setState(() => mesaj = 'Daha eski bir olay var.');
                    return;
                  }
                  sira++;
                  if (sira == karisik.length) Kapsam.of(context).puanEkle(20);
                  setState(() => mesaj = sira == karisik.length
                      ? 'Zaman çizgisi tamam, +20 puan!'
                      : 'Doğru, sıradaki?');
                },
        ),
      if (sira == karisik.length)
        FilledButton(
          onPressed: () => setState(() {
            karisik = siralamaSec(Kapsam.of(context).kademe);
            sira = 0;
            mesaj = 'En eski olaydan başlayarak dokun.';
          }),
          child: const Text('Yeni tur'),
        ),
    ]);
  }
}

/// Her turda havuzdan kademeye göre 4, 6 ya da 8 çift gelir.
const eslesmeler = {
  'Fatih Sultan Mehmet': 'İstanbul’un Fethi',
  'Alp Arslan': 'Malazgirt',
  'Mimar Sinan': 'Selimiye Camii',
  'Mehmet Akif': 'İstiklal Marşı',
  'Piri Reis': 'Dünya Haritası',
  'Evliya Çelebi': 'Seyahatname',
  'Cezeri': 'Filli Saat',
  'İbn Sina': 'Tıp Kanunu',
  'Harezmi': 'Cebir',
  'Bilge Kağan': 'Orhun Yazıtları',
  'Kaşgarlı Mahmud': 'Divanü Lugati’t-Türk',
  'Yusuf Has Hacib': 'Kutadgu Bilig',
  'Mevlana': 'Mesnevi',
  'Ali Kuşçu': 'Gök bilimi',
  'Gutenberg': 'Matbaa',
  'Kristof Kolomb': 'Amerika yolculuğu',
  'Mete Han': 'Onlu ordu düzeni',
  'Kanuni': 'Kanunnameler',
  'Barbaros': 'Preveze Zaferi',
  'Neil Armstrong': 'Ay’da ilk adım',
  'Sümerler': 'Çivi yazısı',
  'Lidyalılar': 'İlk para',
  'Hititler': 'Hattuşa',
  'Nene Hatun': 'Aziziye Tabyası',
};

class EslestirmeOyunu extends StatefulWidget {
  const EslestirmeOyunu({super.key});

  @override
  State<EslestirmeOyunu> createState() => _EslestirmeOyunuState();
}

class _EslestirmeOyunuState extends State<EslestirmeOyunu> {
  late List<String> kisiler, sagdakiler;
  final bulunan = <String>{};
  String? kisi;
  String mesaj = '';

  bool _kuruldu = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_kuruldu) return;
    _kuruldu = true;
    yeniTur();
  }

  void yeniTur() {
    kisiler = (eslesmeler.keys.toList()..shuffle())
        .take(4 + Kapsam.of(context).kademe * 2)
        .toList();
    sagdakiler = [for (final k in kisiler) eslesmeler[k]!]..shuffle();
    bulunan.clear();
    kisi = null;
    mesaj = 'Önce bir kişi, sonra eşini seç.';
  }

  void sec(String eser) {
    if (kisi == null) return;
    cevapSesi(context, eslesmeler[kisi] == eser);
    if (eslesmeler[kisi] == eser) {
      bulunan.add(kisi!);
      mesaj = 'Doğru!';
      if (bulunan.length == kisiler.length) {
        Kapsam.of(context).puanEkle(20);
        mesaj = 'Hepsini buldun, +20 puan!';
      }
    } else {
      mesaj = 'Tekrar dene.';
    }
    setState(() => kisi = null);
  }

  @override
  Widget build(BuildContext context) => oyunSayfasi('Eşleştirme', [
        if (bulunan.length == kisiler.length) ...[
          Sonuc(mesaj, ikon: Icons.join_inner),
          FilledButton(
              onPressed: () => setState(yeniTur),
              child: const Text('Yeni tur')),
        ] else
          Aciklama(mesaj),
        const Baslik('Kişiler'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final k in kisiler)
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
