import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'tekrar.dart';
import 'oyun_ortak.dart';
import 'kademe_veri.dart';
import 'yeni_oyunlar.dart' show Sual, sualCoz;

// ---------------- Hafıza Kartları ----------------

const hafizaCiftleri = [
  ('Fatih Sultan Mehmet', 'İstanbul’un Fethi'),
  ('Alp Arslan', 'Malazgirt Zaferi'),
  ('Mimar Sinan', 'Selimiye Camii'),
  ('Mehmet Akif', 'İstiklal Marşı'),
  ('Piri Reis', 'Dünya Haritası'),
  ('Evliya Çelebi', 'Seyahatname'),
  ('Sümerler', 'Çivi Yazısı'),
  ('Lidyalılar', 'İlk Para'),
  ('Cezeri', 'Filli Saat'),
  ('İbn Sina', 'Tıp Kanunu'),
  ('Harezmi', 'Cebir'),
  ('Bilge Kağan', 'Orhun Yazıtları'),
  ('Kaşgarlı Mahmud', 'Türkçe Sözlük'),
  ('Yusuf Has Hacib', 'Kutadgu Bilig'),
  ('Mevlana', 'Mesnevi'),
  ('Gutenberg', 'Matbaa'),
  ('Mete Han', 'Onlu Ordu'),
  ('Kanuni', 'Kanunname'),
  ('Barbaros', 'Preveze Zaferi'),
  ('Armstrong', 'Ay’a İlk Adım'),
  ('Hititler', 'Hattuşa'),
  ('Nene Hatun', 'Aziziye Tabyası'),
  ('Frigler', 'Gordion'),
  ('Urartular', 'Tuşpa'),
];

typedef HafizaKarti = ({int cift, int taraf, String yazi});

/// İlkokulda 4, ortaokulda 6, lisede 8 çift dağıtılır.
List<HafizaKarti> hafizaDestesi(int kademe, [Random? r]) {
  final secilen = [for (var i = 0; i < hafizaCiftleri.length; i++) i]
    ..shuffle(r);
  return [
    for (final i in secilen.take(4 + kademe * 2)) ...[
      (cift: i, taraf: 0, yazi: hafizaCiftleri[i].$1),
      (cift: i, taraf: 1, yazi: hafizaCiftleri[i].$2),
    ]
  ]..shuffle(r);
}

/// Az hamle, çok yıldız.
int hafizaYildizi(int hamle, int cift) => hamle <= cift + 3
    ? 3
    : hamle <= cift * 2 + 2
        ? 2
        : 1;

class HafizaOyunu extends StatefulWidget {
  const HafizaOyunu({super.key});

  @override
  State<HafizaOyunu> createState() => _HafizaOyunuState();
}

class _HafizaOyunuState extends State<HafizaOyunu> {
  List<HafizaKarti>? deste;
  final acik = <int>[];
  final bulunan = <int>{};
  int hamle = 0;
  Timer? kapat;

  @override
  void dispose() {
    kapat?.cancel();
    super.dispose();
  }

  void dokun(int i) {
    final d = deste!;
    if (acik.length == 2 || acik.contains(i) || bulunan.contains(d[i].cift)) {
      return;
    }
    setState(() => acik.add(i));
    if (acik.length < 2) return;
    hamle++;
    if (d[acik[0]].cift == d[acik[1]].cift) {
      setState(() {
        bulunan.add(d[i].cift);
        acik.clear();
      });
      cevapSesi(context, true);
      if (bulunan.length == d.length ~/ 2) {
        final y = hafizaYildizi(hamle, bulunan.length);
        Kapsam.of(context)
          ..yildizKaydet('hafiza', y)
          ..puanEkle(y * 10);
      }
    } else {
      cevapSesi(context, false);
      kapat = Timer(const Duration(milliseconds: 900), () {
        if (mounted) setState(acik.clear);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = deste ??= hafizaDestesi(Kapsam.of(context).kademe);
    final cift = d.length ~/ 2;
    final bitti = bulunan.length == cift;
    return oyunSayfasi('Hafıza Kartları', [
      if (bitti)
        Sonuc(
            '$hamle hamlede bitirdin! +${hafizaYildizi(hamle, cift) * 10} puan')
      else
        Aciklama('Kişiyi eseriyle eşleştir • $hamle hamle'),
      GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.9,
        children: [for (var i = 0; i < d.length; i++) kart(i, d[i])],
      ),
      if (bitti) ...[
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => setState(() {
            deste = null;
            bulunan.clear();
            acik.clear();
            hamle = 0;
          }),
          child: const Text('Yeni tur'),
        ),
      ],
    ]);
  }

  Widget kart(int i, HafizaKarti k) {
    final eslesti = bulunan.contains(k.cift);
    final gorunur = eslesti || acik.contains(i);
    return Material(
      key: Key('kart-${k.cift}-${k.taraf}'),
      color: eslesti
          ? kYesil
          : gorunur
              ? Colors.white
              : kMor,
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => dokun(i),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
              child: gorunur
                  ? Text(k.yazi,
                      key: const ValueKey(true),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: eslesti ? Colors.white : kMurekkep,
                          fontWeight: FontWeight.w800,
                          fontSize: 13))
                  : const Icon(Icons.explore,
                      key: ValueKey(false), color: kAltin, size: 34),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- Yıldırım Turu ----------------

/// İlkokulda 90, diğer kademelerde 60 saniye.
int yildirimSuresi(int kademe) => kademe == 0 ? 90 : 60;

class YildirimOyunu extends StatefulWidget {
  const YildirimOyunu({super.key});

  @override
  State<YildirimOyunu> createState() => _YildirimOyunuState();
}

class _YildirimOyunuState extends State<YildirimOyunu> {
  late final sorular = [
    for (final c in cagHavuzu(Kapsam.of(context).kademe)) ...c
  ]..shuffle();
  Timer? sayac;
  Sual? sual;
  int get sure => yildirimSuresi(Kapsam.of(context).kademe);
  int kalan = 60, no = 0, dogru = 0, seri = 0, puan = 0;
  String mesaj = 'Art arda doğrular daha çok puan getirir.';
  bool basladi = false, bitti = false;

  @override
  void dispose() {
    sayac?.cancel();
    super.dispose();
  }

  void basla() {
    sayac?.cancel();
    setState(() {
      sorular.shuffle();
      kalan = sure;
      no = dogru = seri = puan = 0;
      sual = null;
      mesaj = 'Haydi!';
      basladi = true;
      bitti = false;
    });
    sayac = Timer.periodic(const Duration(seconds: 1), (_) => azalt(1));
  }

  void azalt(int saniye) {
    if (bitti) return;
    setState(() => kalan = max(0, kalan - saniye));
    if (kalan > 0) return;
    sayac?.cancel();
    setState(() => bitti = true);
    Kapsam.of(context)
      ..yildizKaydet('yildirim', dogru)
      ..puanEkle(puan);
  }

  void cevapla(String y) {
    final s = sual!;
    final bildi = y == s.dogru;
    cevapSesi(context, bildi);
    sualKaydet(context, s, bildi);
    setState(() {
      if (bildi) {
        dogru++;
        seri++;
        // Her üç doğruda bir, soru başına puan artar (en çok 3).
        puan += min(3, 1 + seri ~/ 3);
        mesaj = seri >= 3 ? 'Harika! $seri doğru art arda' : 'Doğru!';
      } else {
        seri = 0;
        mesaj = 'Doğrusu: ${s.dogru} (−3 saniye)';
      }
      no = (no + 1) % sorular.length;
      sual = null;
    });
    if (!bildi) azalt(3);
  }

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    if (!basladi || bitti) {
      return oyunSayfasi('Yıldırım Turu', [
        if (bitti)
          Sonuc('$dogru doğru • +$puan puan',
              alt: 'Rekorun: ${d.yildiz('yildirim')}', ikon: Icons.bolt)
        else ...[
          const Icon(Icons.bolt, size: 90, color: kAltin),
          Ozet('$sure saniyede kaç soru bilirsin?'),
          Text('Rekorun: ${d.yildiz('yildirim')}',
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
        ],
        FilledButton(
            onPressed: basla, child: Text(bitti ? 'Tekrar oyna' : 'Başla')),
      ]);
    }
    final s = sual ??= sualCoz(sorular[no], d.kademe);
    return oyunSayfasi('Yıldırım Turu', [
      OyunDurumu(
          sol: '$kalan sn',
          sag: '$puan puan',
          oran: kalan / sure,
          renk: kalan > 15 ? kYesil : kBakir),
      Text(mesaj,
          textAlign: TextAlign.center, style: const TextStyle(color: kSoluk)),
      const SizedBox(height: 12),
      SoruKarti(s.soru),
      for (final y in s.secenekler) Secenek(y, onTap: () => cevapla(y)),
    ]);
  }
}
