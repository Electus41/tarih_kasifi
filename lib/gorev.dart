import 'package:flutter/material.dart';
import 'durum.dart';
import 'hikaye.dart';
import 'ortak.dart';
import 'tekrar.dart';
import 'efekt.dart';
import 'oyun_ortak.dart';
import 'kademe_veri.dart';
import 'yeni_oyunlar.dart' show Sual, sualCoz;

/// Gün sırasına göre seçilen soru; o gün boyunca aynı kalır.
String gununSorusu(int gun, [int kademe = 1]) {
  final hepsi = [for (final c in cagHavuzu(kademe)) ...c];
  return hepsi[gun % hepsi.length];
}

/// Ana sayfadaki üç görevli kart.
class GorevKarti extends StatelessWidget {
  const GorevKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final biten = d.gorevler.where((g) => g).length;
    return Kart(
      renk: kVurgu,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(
            biten == 3
                ? 'Günün görevi tamam! +20 puan'
                : 'Günün görevi: $biten / 3',
            style: const TextStyle(
                color: kMurekkep, fontSize: 17, fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        for (final (i, ad, VoidCallback ac) in [
          (0, 'Günün sorusunu cevapla', () => git(context, const SoruSayfasi())),
          (1, 'Bir hikâye tamamla', () => git(context, const HikayeSayfasi())),
          (2, 'Bugün 30 puan topla (${d.bugunkuPuan})', () {}),
        ])
          ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            leading: Icon(
                d.gorevler[i]
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: d.gorevler[i] ? kYesil : kSoluk),
            title: Text(ad),
            trailing: i < 2 ? const Icon(Icons.chevron_right) : null,
            onTap: i < 2 ? ac : null,
          ),
      ]),
    );
  }
}

class SoruSayfasi extends StatefulWidget {
  const SoruSayfasi({super.key});

  @override
  State<SoruSayfasi> createState() => _SoruSayfasiState();
}

class _SoruSayfasiState extends State<SoruSayfasi> {
  Sual? sual;
  String? secim;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final s = sual ??= sualCoz(gununSorusu(gunNo(), d.kademe), d.kademe);
    final cevaplanmisti = d.gorevler[0] && secim == null;
    return Scaffold(
      appBar: AppBar(title: const Text('Günün Sorusu')),
      body: Govde(cocuklar: [
        SoruKarti(s.soru),
        if (cevaplanmisti)
          Text('Bugünkü soruyu cevapladın. Doğru cevap: ${s.dogru}',
              style: const TextStyle(fontSize: 16))
        else
          for (final y in s.secenekler)
            Secenek(
              y,
              sonuc: isaret(y, secim, s.dogru),
              onTap: secim != null
                  ? null
                  : () {
                      cevapSesi(context, y == s.dogru);
                      sualKaydet(context, s, y == s.dogru);
                      setState(() => secim = y);
                      d.soruCevaplandi(y == s.dogru);
                    },
            ),
      ]),
    );
  }
}
