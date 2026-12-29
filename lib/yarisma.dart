import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'soru_veri.dart';
import 'tekrar.dart';
import 'veri.dart';

/// Her seviyeden kaç soru gelir ve doğru cevap kaç puan verir.
const _seviyeBasi = 4;
const _puanlar = [10, 15, 20];

/// Kademeye göre üç etabın soru zorluğu: 0 kolay, 1 orta, 2 zor.
const etaplar = [
  [0, 0, 0],
  [0, 1, 1],
  [1, 2, 2],
];

/// Kolaydan zora 12 soru; 3 can, 3 joker, her soruda açıklama.
class YarismaOyunu extends StatefulWidget {
  const YarismaOyunu({super.key});

  @override
  State<YarismaOyunu> createState() => _YarismaOyunuState();
}

class _YarismaOyunuState extends State<YarismaOyunu> {
  late List<List<String>> havuz;
  late List<List<String>> tur;
  List<String> secenekler = const [];
  int no = 0, can = 3, dogru = 0, seri = 0, puan = 0;
  int yariHakki = 2, degisHakki = 1;
  String? secim;
  final elenen = <String>{};
  bool bitti = false;

  int get seviye => no ~/ _seviyeBasi;
  List<String> get s => tur[no];

  bool _kuruldu = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_kuruldu) return;
    _kuruldu = true;
    yeniTur();
  }

  void yeniTur() {
    // Aynı listeyi paylaşan etaplar aynı soruyu iki kez vermez.
    final karisik = [for (final l in yarismaSorulari) List.of(l)..shuffle()];
    havuz = [
      for (final i in etaplar[Kapsam.of(context).kademe]) karisik[i]
    ];
    tur = [
      for (final l in havuz)
        for (var i = 0; i < _seviyeBasi; i++) l.removeLast().split('|')
    ];
    no = dogru = seri = puan = 0;
    can = 3;
    yariHakki = 2;
    degisHakki = 1;
    bitti = false;
    temizle();
  }

  void temizle() {
    secim = null;
    elenen.clear();
    secenekler = const [];
  }

  List<String> sec() {
    final yanlis = s.sublist(3, 6)..shuffle();
    // İlkokulda üç, diğer kademelerde dört seçenek.
    final kac = Kapsam.of(context).kademe == 0 ? 2 : 3;
    return [s[2], ...yanlis.take(kac)]..shuffle();
  }

  void cevapla(String y) {
    final bildi = y == s[2];
    cevapSesi(context, bildi);
    sualKaydet(context, (soru: s[1], dogru: s[2], secenekler: s.sublist(2, 6)),
        bildi,
        cag: int.parse(s[0]));
    if (bildi) {
      seri++;
      dogru++;
      final kazanc = _puanlar[seviye] + (seri >= 3 ? 5 : 0);
      puan += kazanc;
      Kapsam.of(context).puanEkle(kazanc);
    } else {
      seri = 0;
      can--;
    }
    setState(() => secim = y);
  }

  void ilerle() {
    final son = can == 0 || no == tur.length - 1;
    setState(() {
      if (son) {
        bitti = true;
      } else {
        no++;
        temizle();
      }
    });
    if (son) {
      Kapsam.of(context)
        ..yildizKaydet('yarisma', dogru)
        ..yildizKaydet('yarisma-rekor', puan);
    }
  }

  /// Yanlışların çoğunu eler; doğru ile bir yanlış kalır.
  void yariYariya() {
    final yanlis = secenekler.where((y) => y != s[2]).toList()..shuffle();
    setState(() {
      yariHakki--;
      elenen.addAll(yanlis.take(max(1, yanlis.length - 1)));
    });
  }

  void degistir() => setState(() {
        degisHakki--;
        tur[no] = havuz[seviye].removeLast().split('|');
        temizle();
      });

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    if (bitti) {
      return oyunSayfasi('Bilgi Yarışması', [
        Sonuc('$dogru / ${tur.length} doğru • $puan puan',
            alt: dogru == tur.length
                ? 'Unvan: Tarih profesörü'
                : dogru >= 9
                    ? 'Unvan: Bilge yarışmacı'
                    : dogru >= 5
                        ? 'Unvan: Meraklı öğrenci'
                        : 'Bir tur daha dene!',
            basari: dogru >= 5),
        Text('Rekorun: ${d.yildiz('yarisma-rekor')} puan',
            textAlign: TextAlign.center),
        const SizedBox(height: 16),
        FilledButton(
            onPressed: () => setState(yeniTur), child: const Text('Yeni tur')),
      ]);
    }
    if (secenekler.isEmpty) secenekler = sec();
    return oyunSayfasi('Bilgi Yarışması', [
      OyunDurumu(
          sol: '${yarismaSeviyeleri[seviye]} • ${no + 1} / ${tur.length}',
          can: can,
          sag: seri >= 2 ? '$puan puan • Seri $seri' : '$puan puan',
          oran: no / tur.length),
      SoruKarti(s[1]),
      for (final y in secenekler)
        if (!elenen.contains(y))
          Secenek(y,
              sonuc: isaret(y, secim, s[2]),
              onTap: secim == null ? () => cevapla(y) : null),
      if (secim == null)
        Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
          TextButton.icon(
              onPressed:
                  yariHakki > 0 && elenen.isEmpty ? yariYariya : null,
              icon: const Icon(Icons.filter_2),
              label: Text('Yarı yarıya ($yariHakki)')),
          TextButton.icon(
              onPressed: degisHakki > 0 ? degistir : null,
              icon: const Icon(Icons.swap_horiz),
              label: Text('Soruyu değiştir ($degisHakki)')),
        ])
      else ...[
        Kart(
            renk: kVurgu,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(caglar[int.parse(s[0])],
                      style: const TextStyle(
                          color: kBakir, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(s[6], style: const TextStyle(height: 1.4)),
                ])),
        FilledButton(
            onPressed: ilerle,
            child: Text(can == 0 || no == tur.length - 1
                ? 'Sonucu gör'
                : 'Devam et')),
      ],
    ]);
  }
}
