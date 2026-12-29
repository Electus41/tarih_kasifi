import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'oyun_veri.dart';
import 'veri.dart';
import 'yeni_oyunlar.dart';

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
          : '$_soruSayisi soruda $_gecme doğru yap, +50 puan kazan',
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

  List<Sual> hazirla() {
    final havuz = [...cagSorulari[haftaKonusu(hafta)]]..shuffle();
    return [
      for (final s in havuz.take(_soruSayisi))
        sualCoz(s, Kapsam.of(context).kademe),
    ];
  }

  void sec(String y) {
    final bildi = y == sualler![no].dogru;
    cevapSesi(context, bildi);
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
    final d = Kapsam.of(context);
    final ad = '$haftaOneki$hafta';
    if (no == sualler!.length && dogru >= _gecme && !d.favoriler.contains(ad)) {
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
        if (bitti) ...[
          Sonuc(
              dogru >= _gecme
                  ? '$dogru / ${liste.length} doğru. Haftayı tamamladın!'
                  : '$dogru / ${liste.length} doğru. $_gecme doğru gerekiyor.',
              basari: dogru >= _gecme),
          FilledButton(
            onPressed: () => setState(() {
              sualler = null;
              no = dogru = 0;
              secim = null;
            }),
            child: const Text('Tekrar oyna'),
          ),
        ] else ...[
          OyunDurumu(
              sol:
                  '${caglar[haftaKonusu(hafta)]} • ${no + 1} / ${liste.length}',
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
