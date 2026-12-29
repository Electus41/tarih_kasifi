import 'package:flutter/material.dart';
import 'ders_veri.dart';
import 'durum.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'tekrar.dart';
import 'yaris.dart';

/// Kademenin sınıfları.
const kademeSiniflari = [
  [4],
  [5, 6, 7, 8],
  [9, 10, 11, 12],
];

/// 9-11. sınıf ünitelerinin çağları, programdaki sırayla.
const _liseCaglari = {
  9: [null, 0, 1],
  10: [1, 1, 2],
  11: [2, 3, 3],
};

/// Ünitenin ait olduğu çağ; yöntem ünitesinde null.
int? uniteCagi(Unite u) => switch (u.sinif) {
      5 => 0,
      6 => 1,
      7 => 2,
      4 || 8 || 12 => 3,
      _ => _liseCaglari[u.sinif]![
          uniteler.where((x) => x.sinif == u.sinif).toList().indexOf(u)],
    };

/// Bir çağın çocuğun kademesindeki üniteleri.
List<Unite> cagUniteleri(int cag, int kademe) => [
      for (final u in uniteler)
        if (kademeSiniflari[kademe].contains(u.sinif) && uniteCagi(u) == cag) u
    ];

String uniteAnahtari(Unite u) => 'u:${u.sinif}:${u.ad}';

/// Sınav provasındaki soru sayısı; diğer sınıflarda karışık tekrar.
(String, int) provaBilgisi(int sinif) => switch (sinif) {
      8 => ('LGS provası', 10),
      12 => ('YKS provası', 20),
      4 => ('Karışık tekrar', 8),
      5 || 6 || 7 => ('Karışık tekrar', 9),
      _ => ('Karışık tekrar', 12),
    };

List<TurSorusu> _tur(Iterable<(String, int?)> satirlar) => [
      for (final (s, cag) in satirlar)
        (
          satir: s.substring(0, s.lastIndexOf('|')),
          cag: cag,
          aciklama: s.substring(s.lastIndexOf('|') + 1),
        )
    ];

/// Alt menüdeki Okul bölümü.
class OkulEkrani extends StatefulWidget {
  const OkulEkrani({super.key});

  @override
  State<OkulEkrani> createState() => _OkulEkraniState();
}

class _OkulEkraniState extends State<OkulEkrani> {
  int? secili;

  void prova(int sinif) {
    final (ad, adet) = provaBilgisi(sinif);
    final sorular = _tur([
      for (final u in uniteler.where((u) => u.sinif == sinif))
        for (final s in u.sorular) (s, uniteCagi(u))
    ]..shuffle())
        .take(adet)
        .toList();
    git(
      context,
      SoruTuru(
        baslik: ad,
        sorular: sorular,
        aninda: false,
        sonuc: (context, c) {
          final n = c.where((x) => x).length;
          return [
            Sonuc('$n / ${c.length} doğru',
                alt: 'Yanlışların Yanlışlarım defterine eklendi.',
                ikon: Icons.assignment_turned_in,
                basari: n * 2 >= c.length),
            for (var i = 0; i < c.length; i++)
              Kart(
                renk: c[i] ? kDogruZemin : kYanlisZemin,
                child: Text('${i + 1}. ${sorular[i].satir.split('|')[0]}\n'
                    'Cevap: ${sorular[i].satir.split('|')[1]}\n'
                    '${sorular[i].aciklama}'),
              ),
            FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Okul Köşesine dön')),
          ];
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final siniflar = kademeSiniflari[d.kademe];
    final sinif = siniflar.contains(secili) ? secili! : siniflar.first;
    final (ad, adet) = provaBilgisi(sinif);
    return Govde(cocuklar: [
      const Baslik('Okul Köşesi'),
      const Aciklama('Derse yardımcı kısa özetler ve sorular. '
          'Ders kitabının yerini tutmaz.'),
      const TekrarKarti(),
      const Baslik('Üniteler'),
      Wrap(spacing: 8, runSpacing: 4, children: [
        for (final s in siniflar)
          ChoiceChip(
              label: Text('$s. sınıf'),
              selected: s == sinif,
              onSelected: (_) => setState(() => secili = s)),
      ]),
      const SizedBox(height: 12),
      for (final u in uniteler.where((u) => u.sinif == sinif))
        Satir(
          baslik: u.ad,
          alt: d.yildiz(uniteAnahtari(u)) == 0
              ? '${u.sorular.length} soru'
              : 'En iyi: ${d.yildiz(uniteAnahtari(u))} / ${u.sorular.length}',
          ikon: Icons.menu_book,
          renk: kYesil,
          son: d.yildiz(uniteAnahtari(u)) == u.sorular.length
              ? const Icon(Icons.check_circle, color: kYesil)
              : null,
          onTap: () => git(context, UniteSayfasi(unite: u)),
        ),
      const Baslik('Kendini dene'),
      Satir(
          baslik: ad,
          alt: '$adet soru • sonuçlar en sonda',
          ikon: Icons.assignment,
          renk: kBakir,
          onTap: () => prova(sinif)),
      Satir(
          baslik: 'Sınıf Yarışı',
          alt: 'Kodla aynı soruları çöz',
          ikon: Icons.groups,
          renk: kMor,
          onTap: () => git(context, const YarisSayfasi())),
    ]);
  }
}

class UniteSayfasi extends StatelessWidget {
  const UniteSayfasi({super.key, required this.unite});
  final Unite unite;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    return oyunSayfasi('${unite.sinif}. sınıf', [
      DetayBasligi(
          ikon: Icons.menu_book,
          renk: kYesil,
          baslik: unite.ad,
          alt: '${unite.sorular.length} soru'),
      const Baslik('Kısa özet'),
      for (final o in unite.ozet)
        Kart(child: Text(o, style: const TextStyle(height: 1.5))),
      FilledButton(
        onPressed: () => git(
          context,
          SoruTuru(
            baslik: unite.ad,
            sorular: _tur([
              for (final s in unite.sorular) (s, uniteCagi(unite))
            ]..shuffle()),
            bitti: (c) {
              final n = c.where((x) => x).length;
              final eski = d.yildiz(uniteAnahtari(unite));
              // Yalnızca öncekinden iyi sonuç puan getirir.
              if (n > eski) d.puanEkle((n - eski) * 5);
              d.yildizKaydet(uniteAnahtari(unite), n);
            },
            sonuc: (context, c) => [
              Sonuc('${c.where((x) => x).length} / ${c.length} doğru',
                  ikon: Icons.menu_book,
                  basari: c.where((x) => x).length * 2 >= c.length),
              FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Üniteye dön')),
            ],
          ),
        ),
        child: const Text('Soruları çöz'),
      ),
    ]);
  }
}
