import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'durum.dart';
import 'kademe_veri.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'tekrar.dart';
import 'veri.dart';
import 'yeni_oyunlar.dart' show sualCoz;

/// Her cihazda aynı sırayı üreten sayı üreteci.
class Zar implements Random {
  Zar(int tohum) : _x = tohum % 2147483646 + 1 {
    for (var i = 0; i < 5; i++) {
      _ilerle();
    }
  }
  int _x;

  int _ilerle() => _x = _x * 48271 % 2147483647;

  @override
  int nextInt(int max) => _ilerle() % max;
  @override
  bool nextBool() => nextInt(2) == 1;
  @override
  double nextDouble() => _ilerle() / 2147483647;
}

typedef Yaris = ({int kademe, int? cag, int tohum});

/// Kod: kademe (1-3), çağ (0 karışık, 1-4), dört haneli sıra.
String yarisKodu(int kademe, int? cag, int tohum) =>
    '${kademe + 1}${cag == null ? 0 : cag + 1}'
    '${(tohum % 10000).toString().padLeft(4, '0')}';

Yaris? yarisCoz(String kod) {
  if (!RegExp(r'^[1-3][0-4]\d{4}$').hasMatch(kod)) return null;
  final cag = int.parse(kod[1]);
  return (
    kademe: int.parse(kod[0]) - 1,
    cag: cag == 0 ? null : cag - 1,
    tohum: int.parse(kod),
  );
}

/// Koddan on soru; aynı kod her yerde aynı soruları verir.
List<TurSorusu> yarisSorulari(Yaris y) {
  final havuz = cagHavuzu(y.kademe);
  final hepsi = <TurSorusu>[
    for (var c = 0; c < havuz.length; c++)
      if (y.cag == null || y.cag == c)
        for (final s in havuz[c]) (satir: s, cag: c, aciklama: null),
  ]..shuffle(Zar(y.tohum));
  return hepsi.take(10).toList();
}

class YarisSayfasi extends StatefulWidget {
  const YarisSayfasi({super.key});

  @override
  State<YarisSayfasi> createState() => _YarisSayfasiState();
}

class _YarisSayfasiState extends State<YarisSayfasi> {
  final kutu = TextEditingController();
  int? cag;
  String? kod, hata;

  @override
  void dispose() {
    kutu.dispose();
    super.dispose();
  }

  void basla(String k) {
    final y = yarisCoz(k.trim());
    setState(() => hata = y == null ? 'Kod 6 rakam olmalı.' : null);
    if (y == null) return;
    final saat = Stopwatch()..start();
    final zar = Zar(y.tohum + 7);
    git(
      context,
      SoruTuru(
        baslik: 'Yarış ${k.trim()}',
        sorular: yarisSorulari(y),
        coz: (s) => sualCoz(s, y.kademe, zar),
        bitti: (_) => saat.stop(),
        sonuc: (context, c) {
          final n = c.where((x) => x).length;
          final sn = saat.elapsed.inSeconds;
          final ozet = 'Tarih Kâşifi yarışı ${k.trim()}: '
              '$n / ${c.length} doğru, ${sn ~/ 60} dk ${sn % 60} sn';
          return [
            Sonuc('$n / ${c.length} doğru',
                alt: 'Süre: ${sn ~/ 60} dk ${sn % 60} sn',
                ikon: Icons.sports_score,
                basari: n >= 5),
            Kart(
                renk: kVurgu,
                child: Text(
                    'Kod: ${k.trim()}\nBu ekranı öğretmenine göster. '
                    'Eşitlikte kısa süre öne geçer.',
                    textAlign: TextAlign.center)),
            OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: ozet));
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Sonuç kopyalandı.')));
                },
                icon: const Icon(Icons.copy),
                label: const Text('Sonucu kopyala')),
            const SizedBox(height: 10),
            FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Bitir')),
          ];
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kademe = Kapsam.of(context).kademe;
    return oyunSayfasi('Sınıf Yarışı', [
      const Aciklama('Aynı kodu yazan herkes aynı 10 soruyu çözer. '
          'Ad, okul ya da sonuç hiçbir yere gönderilmez.'),
      const Baslik('Yarışa katıl'),
      TextField(
        key: const Key('yarisKutusu'),
        controller: kutu,
        maxLength: 6,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
            hintText: 'Yarış kodu', counterText: '', errorText: hata),
      ),
      const SizedBox(height: 10),
      FilledButton(
          onPressed: () => basla(kutu.text), child: const Text('Başla')),
      const Baslik('Yarış oluştur'),
      Text('Düzey: ${kademeler[kademe]}',
          style: const TextStyle(color: kSoluk)),
      const SizedBox(height: 6),
      Wrap(spacing: 8, runSpacing: 4, children: [
        for (var i = -1; i < caglar.length; i++)
          ChoiceChip(
              label: Text(i < 0 ? 'Karışık' : caglar[i]),
              selected: cag == (i < 0 ? null : i),
              onSelected: (_) => setState(() {
                    cag = i < 0 ? null : i;
                    kod = null;
                  })),
      ]),
      const SizedBox(height: 10),
      OutlinedButton(
          onPressed: () => setState(
              () => kod = yarisKodu(kademe, cag, Random().nextInt(10000))),
          child: const Text('Kod oluştur')),
      if (kod != null) ...[
        const SizedBox(height: 12),
        Kart(
          renk: kVurgu,
          child: Column(children: [
            const Text('Bu kodu tahtaya yaz:'),
            Text(kod!,
                key: const Key('yarisKodu'),
                style: const TextStyle(
                    fontSize: 40,
                    letterSpacing: 8,
                    fontWeight: FontWeight.w900)),
          ]),
        ),
        FilledButton(
            onPressed: () => basla(kod!),
            child: const Text('Bu yarışı ben de çöz')),
      ],
    ]);
  }
}
