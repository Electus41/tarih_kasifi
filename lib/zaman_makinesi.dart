import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'veri.dart';

/// Eşyalar, sıra numarası [caglar] ile aynı olan çağlara ayrılmıştır.
const zamanEsyalari = [
  // İlk
  [
    'Çivi yazılı tablet',
    'Piramit inşaatı',
    'Hititlerin aslanlı kapısı',
    'İlk madeni para',
    'Mısır papirüsü',
    'Truva atı anlatısı',
    'Olimpiyatların ilk oyunları',
    'Urartu kalesi',
    'Mete Han’ın ordusu',
    'Kadeş Antlaşması',
    'Tekerleğin ilk kullanımı',
    'Atina meclisi',
  ],
  // Orta
  [
    'Orhun Yazıtları',
    'Uygurların matbaası',
    'Kaşgarlı’nın sözlüğü',
    'Malazgirt’teki atlılar',
    'Selçuklu kervansarayı',
    'Cezeri’nin filli saati',
    'Mevlana’nın Mesnevi’si',
    'İbn Sina’nın tıp kitabı',
    'Viking gemisi',
    'Şövalye zırhı',
    'Göktürk otağı',
    'Kutadgu Bilig',
  ],
  // Yeni
  [
    'Fetih toplarından biri',
    'Gutenberg’in baskı makinesi',
    'Piri Reis’in haritası',
    'Selimiye’nin çizimi',
    'Galileo’nun teleskobu',
    'Kolomb’un gemisi',
    'Hezarfen’in kanatları',
    'Evliya’nın gezi defteri',
    'Kanuni’nin kanunnamesi',
    'Leonardo’nun eskizleri',
    'Lale Devri bahçesi',
    'İstanbul’da ilk Türk matbaası',
  ],
  // Yakın
  [
    'Buharlı tren',
    'Telgraf makinesi',
    'Ampul',
    'Bandırma Vapuru',
    'İlk Meclis’in sırası',
    'Latin harfli ilk alfabe kitabı',
    'Radyo',
    'Uçak',
    'Ay’a giden roket',
    'Boğaziçi Köprüsü',
    'Bilgisayar',
    'Akıllı telefon',
  ],
];

const _can = 3, _tur = 15;

class ZamanMakinesi extends StatefulWidget {
  const ZamanMakinesi({super.key});

  @override
  State<ZamanMakinesi> createState() => _ZamanMakinesiState();
}

class _ZamanMakinesiState extends State<ZamanMakinesi> {
  late List<(String, int)> deste = karistir();
  int no = 0, can = _can, dogru = 0, seri = 0, puan = 0;
  String mesaj = 'Eşyayı ait olduğu çağa gönder.';

  List<(String, int)> karistir() => ([
        for (var c = 0; c < zamanEsyalari.length; c++)
          for (final e in zamanEsyalari[c]) (e, c)
      ]..shuffle())
          .take(_tur)
          .toList();

  bool get bitti => can == 0 || no >= deste.length;

  void gonder(int cag) {
    final (ad, gercek) = deste[no];
    final bildi = cag == gercek;
    cevapSesi(context, bildi);
    setState(() {
      if (bildi) {
        dogru++;
        seri++;
        puan += seri >= 3 ? 4 : 2;
        mesaj = seri >= 3 ? 'Süper seri: $seri!' : 'Doğru zamana gitti!';
      } else {
        seri = 0;
        can--;
        mesaj = '$ad: ${caglar[gercek]}';
      }
      no++;
    });
    if (bitti) Kapsam.of(context).puanEkle(puan);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Zaman Makinesi')),
        body: Govde(cocuklar: [
          if (bitti) ...[
            Kutlama(ikon: Icons.rocket_launch, basari: can > 0),
            Text('$dogru doğru • +$puan puan',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() {
                deste = karistir();
                no = dogru = seri = puan = 0;
                can = _can;
                mesaj = 'Yeni yolculuk!';
              }),
              child: const Text('Tekrar oyna'),
            ),
          ] else ...[
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('${no + 1} / ${deste.length}'),
              Row(children: [
                for (var i = 0; i < _can; i++)
                  Icon(i < can ? Icons.favorite : Icons.favorite_border,
                      color: kBakir),
              ]),
              Text('$puan puan'),
            ]),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (c, a) => ScaleTransition(
                  scale: a, child: RotationTransition(turns: a, child: c)),
              child: Kart(
                key: ValueKey(no),
                renk: kMurekkep,
                child: SizedBox(
                  height: 110,
                  child: Center(
                    child: Text(deste[no].$1,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900)),
                  ),
                ),
              ),
            ),
            Text(mesaj, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            for (var i = 0; i < caglar.length; i++)
              Kart(
                  onTap: () => gonder(i),
                  child: Text(caglar[i],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w800))),
          ],
        ]),
      );
}
