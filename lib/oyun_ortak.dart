import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'tekrar.dart';

/// Bütün oyunların ortak parçaları; görünüm yalnızca buradan değişir.
Widget oyunSayfasi(String baslik, List<Widget> cocuklar) => Scaffold(
      appBar: AppBar(title: Text(baslik)),
      body: Govde(cocuklar: cocuklar),
    );

class SoruKarti extends StatelessWidget {
  const SoruKarti(this.soru, {super.key});
  final String soru;

  @override
  Widget build(BuildContext context) => Kart(
        renk: kMurekkep,
        child: SizedBox(
          width: double.infinity,
          child: Text(soru,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  height: 1.4,
                  fontWeight: FontWeight.w700)),
        ),
      );
}

/// Cevap verilmediyse null, doğru şıkta true, yanlış seçilen şıkta false.
bool? isaret(String secenek, String? secim, String dogru) => secim == null
    ? null
    : secenek == dogru
        ? true
        : secenek == secim
            ? false
            : null;

class Secenek extends StatelessWidget {
  const Secenek(this.yazi, {super.key, this.onTap, this.sonuc});
  final String yazi;
  final VoidCallback? onTap;

  /// true doğru, false yanlış, null işaretsiz.
  final bool? sonuc;

  @override
  Widget build(BuildContext context) => Kart(
        renk: sonuc == null
            ? Colors.white
            : sonuc!
                ? kDogruZemin
                : kYanlisZemin,
        onTap: onTap,
        child: Row(children: [
          Expanded(
            child: Text(yazi,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: kMurekkep,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
          ),
          if (sonuc != null)
            Icon(sonuc! ? Icons.check_circle : Icons.cancel,
                color: sonuc! ? kYesil : kBakir),
        ]),
      );
}

/// Oyun üstündeki ilerleme çubuğu, sayaç, canlar ve puan.
class OyunDurumu extends StatelessWidget {
  const OyunDurumu(
      {super.key, required this.sol, this.sag, this.can, this.oran, this.renk});
  final String sol;
  final String? sag;
  final int? can;
  final double? oran;
  final Color? renk;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(children: [
          if (oran != null) ...[
            LinearProgressIndicator(value: oran, color: renk),
            const SizedBox(height: 8),
          ],
          Row(children: [
            Expanded(
                child: Text(sol, style: const TextStyle(color: kSoluk))),
            if (can != null)
              for (var i = 0; i < 3; i++)
                Icon(i < can! ? Icons.favorite : Icons.favorite_border,
                    color: kBakir, size: 20),
            if (sag != null)
              Expanded(
                child: Text(sag!,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                        color: kMurekkep, fontWeight: FontWeight.w800)),
              ),
          ]),
        ]),
      );
}

/// Oyun sonundaki simge, sonuç ve kısa açıklama.
class Sonuc extends StatelessWidget {
  const Sonuc(this.baslik,
      {super.key,
      this.alt,
      this.ikon = Icons.emoji_events,
      this.basari = true});
  final String baslik;
  final String? alt;
  final IconData ikon;
  final bool basari;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 18),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Kutlama(ikon: ikon, basari: basari),
              Ozet(baslik),
              if (alt != null) Text(alt!, textAlign: TextAlign.center),
              // Oyunda bilinemeyen sorular Okul bölümünde çalışılır.
              if (!Kapsam.of(context).okulGizli &&
                  Kapsam.of(context).tekrarZamani.isNotEmpty)
                TextButton.icon(
                    onPressed: () => git(context, const TekrarSayfasi()),
                    icon: const Icon(Icons.school),
                    label: Text('Bilemediklerini Okul’da çalış '
                        '(${Kapsam.of(context).tekrarZamani.length})')),
            ]),
      );
}
