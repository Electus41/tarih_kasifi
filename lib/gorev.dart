import 'package:flutter/material.dart';
import 'durum.dart';
import 'hikaye.dart';
import 'ortak.dart';
import 'oyun_veri.dart';
import 'yeni_oyunlar.dart' show Sual, sualCoz;

/// Gün sırasına göre seçilen soru; o gün boyunca aynı kalır.
String gununSorusu(int gun) {
  final hepsi = [for (final c in cagSorulari) ...c];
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
      renk: const Color(0xFFFFF1D6),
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
    final s = sual ??= sualCoz(gununSorusu(gunNo()), d.kademe);
    final cevaplanmisti = d.gorevler[0] && secim == null;
    return Scaffold(
      appBar: AppBar(title: const Text('Günün Sorusu')),
      body: Govde(cocuklar: [
        Kart(
            child: Text(s.soru,
                style: const TextStyle(
                    fontSize: 19, fontWeight: FontWeight.w700))),
        if (cevaplanmisti)
          Text('Bugünkü soruyu cevapladın. Doğru cevap: ${s.dogru}',
              style: const TextStyle(fontSize: 16))
        else
          for (final y in s.secenekler)
            Kart(
              renk: secim == null
                  ? Colors.white
                  : y == s.dogru
                      ? const Color(0xFFCDEBDD)
                      : y == secim
                          ? const Color(0xFFF6D3CC)
                          : Colors.white,
              onTap: secim != null
                  ? null
                  : () {
                      setState(() => secim = y);
                      d.soruCevaplandi(y == s.dogru);
                    },
              child: Text(y, textAlign: TextAlign.center),
            ),
      ]),
    );
  }
}
