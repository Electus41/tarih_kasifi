import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';

/// 75 saniye → 01:15, bir saatten uzunsa 1:05:00.
String sureYaz(int saniye) {
  String iki(int n) => n.toString().padLeft(2, '0');
  final saat = saniye ~/ 3600;
  final kalan = '${iki(saniye ~/ 60 % 60)}:${iki(saniye % 60)}';
  return saat > 0 ? '$saat:$kalan' : kalan;
}

/// Süre sınırı varken her sayfanın üstünde geri sayan şerit gösterir.
class SayacliEkran extends StatelessWidget {
  const SayacliEkran({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final acik = d.aktif != null && d.sinir > 0;
    return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          acik ? _Serit(d.kalan) : const SizedBox.shrink(),
          Expanded(
            child: MediaQuery.removePadding(
                context: context, removeTop: acik, child: child),
          ),
        ]);
  }
}

class _Serit extends StatelessWidget {
  const _Serit(this.kalan);
  final ValueNotifier<int?> kalan;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int?>(
        valueListenable: kalan,
        builder: (context, n, _) => Material(
          // Son beş dakikada renk değişir.
          color: (n ?? 0) <= 300 ? kBakir : kMurekkep,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.timer_outlined, size: 16, color: Colors.white),
                const SizedBox(width: 6),
                Text('Kalan süre ${sureYaz(n ?? 0)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        fontFeatures: [FontFeature.tabularFigures()])),
              ]),
            ),
          ),
        ),
      );
}
