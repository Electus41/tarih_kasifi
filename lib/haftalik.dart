import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'tekrar.dart';
import 'oyun_ortak.dart';
import 'kademe_veri.dart';
import 'oyun_veri.dart';
import 'veri.dart';
import 'yeni_oyunlar.dart';
import 'gorev_parcalari.dart';

const haftaOneki = 'hafta:';
const _soruSayisi = 10, _gecme = 7;

/// Pazartesi başlayan hafta numarası.
int haftaNo([DateTime? t]) => (gunNo(t) + 3) ~/ 7;

int haftaKonusu(int hafta) => hafta % cagSorulari.length;

int haftaSayisi(Durum d) =>
    d.favoriler.where((f) => f.startsWith(haftaOneki)).length;

class HaftalikKarti extends StatelessWidget {
  const HaftalikKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final h = haftaNo();
    final tamam = Kapsam.of(context).favoriler.contains('$haftaOneki$h');
    return Satir(
      baslik: 'Haftanın görevi: ${caglar[haftaKonusu(h)]}',
      alt: tamam
          ? 'Tamamlandı! Pazartesi yeni konu gelecek.'
          : '3 aşama: sorular, zaman çizgisi, eşya avı • +50 puan',
      ikon: tamam ? Icons.verified : Icons.flag_circle,
      renk: tamam ? kYesil : kBakir,
      onTap: () => git(context, const HaftalikSayfasi()),
    );
  }
}

class HaftalikSayfasi extends StatefulWidget {
  const HaftalikSayfasi({super.key});

  @override
  State<HaftalikSayfasi> createState() => _HaftalikSayfasiState();
}

class _HaftalikSayfasiState extends State<HaftalikSayfasi> {
  final hafta = haftaNo();
  List<Sual>? sualler;
  int no = 0, dogru = 0;
  String? secim;

  /// 0 sorular, 1 zaman çizgisi, 2 eşya avı, 3 tamam.
  int asama = 0;

  List<Sual> hazirla() {
    final havuz = [
      ...cagHavuzu(Kapsam.of(context).kademe)[haftaKonusu(hafta)]
    ]..shuffle();
    return [
      for (final s in havuz.take(_soruSayisi))
        sualCoz(s, Kapsam.of(context).kademe),
    ];
  }

  void sec(String y) {
    final bildi = y == sualler![no].dogru;
    cevapSesi(context, bildi);
    sualKaydet(context, sualler![no], bildi, cag: haftaKonusu(hafta));
    setState(() {
      secim = y;
      if (bildi) dogru++;
    });
  }

  void ileri() {
    setState(() {
      no++;
      secim = null;
    });
  }

  void tamamla() {
    setState(() => asama = 3);
    final d = Kapsam.of(context);
    final ad = '$haftaOneki$hafta';
    if (!d.favoriler.contains(ad)) {
      d
        ..favoriDegistir(ad)
        ..puanEkle(50);
    }
  }

  @override
  Widget build(BuildContext context) {
    final liste = sualler ??= hazirla();
    final bitti = no >= liste.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Haftanın Görevi')),
      body: Govde(cocuklar: [
        if (asama == 1) ...[
          const OyunDurumu(sol: 'Aşama 2 / 3 • Zaman çizgisi', oran: 1 / 3),
          SiralaGorevi(
              cag: haftaKonusu(hafta),
              bitti: () => setState(() => asama = 2)),
        ] else if (asama == 2) ...[
          const OyunDurumu(sol: 'Aşama 3 / 3 • Eşya avı', oran: 2 / 3),
          EsyaAvi(cag: haftaKonusu(hafta), bitti: tamamla),
        ] else if (asama == 3) ...[
          Sonuc('Haftayı tamamladın!',
              alt: 'Toplam ${haftaSayisi(Kapsam.of(context))} hafta rozetin var.',
              ikon: Icons.verified),
          FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Ana sayfaya dön')),
        ] else if (bitti) ...[
          Sonuc(
              dogru >= _gecme
                  ? '$dogru / ${liste.length} doğru. İlk aşama tamam!'
                  : '$dogru / ${liste.length} doğru. $_gecme doğru gerekiyor.',
              basari: dogru >= _gecme),
          FilledButton(
            onPressed: () => setState(() {
              if (dogru >= _gecme) {
                asama = 1;
                return;
              }
              sualler = null;
              no = dogru = 0;
              secim = null;
            }),
            child: Text(dogru >= _gecme ? 'İkinci aşamaya geç' : 'Tekrar dene'),
          ),
        ] else ...[
          OyunDurumu(
              sol:
                  'Aşama 1 / 3 • Soru ${no + 1} / ${liste.length}',
              sag: '$dogru doğru',
              oran: no / liste.length),
          SoruKarti(liste[no].soru),
          for (final y in liste[no].secenekler)
            Secenek(y,
                sonuc: isaret(y, secim, liste[no].dogru),
                onTap: secim == null ? () => sec(y) : null),
          if (secim != null)
            FilledButton(onPressed: ileri, child: const Text('Devam et')),
        ],
      ]),
    );
  }
}
