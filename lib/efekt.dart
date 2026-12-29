import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';

AudioPlayer? _calar;

Future<void> _cal(String ad) async {
  try {
    final c = _calar ??= AudioPlayer();
    await c.stop();
    await c.play(AssetSource('sesler/$ad.wav'));
  } catch (_) {
    // Ses çalınamazsa oyun sessiz sürer.
  }
}

// Testlerde sessiz bir karşılıkla değiştirilebilir.
Future<void> Function(String ad) efektCal = _cal;

/// [ad]: dogru, yanlis ya da basari. Ses kapalıysa çalmaz.
void efekt(BuildContext context, String ad) {
  if (Kapsam.of(context).sesli) efektCal(ad);
}

void cevapSesi(BuildContext context, bool dogru) =>
    efekt(context, dogru ? 'dogru' : 'yanlis');

/// Sonuç ekranlarındaki simge; başarıda konfeti yağar ve ses çalar.
class Kutlama extends StatefulWidget {
  const Kutlama({super.key, this.ikon = Icons.emoji_events, this.basari = true});
  final IconData ikon;
  final bool basari;

  @override
  State<Kutlama> createState() => _KutlamaState();
}

class _KutlamaState extends State<Kutlama> with SingleTickerProviderStateMixin {
  late final akis = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2500));

  @override
  void initState() {
    super.initState();
    if (!widget.basari) return;
    akis.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) efekt(context, 'basari');
    });
  }

  @override
  void dispose() {
    akis.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 140,
        child: CustomPaint(
          foregroundPainter: _Konfeti(akis),
          child: Center(child: Icon(widget.ikon, size: 90, color: kAltin)),
        ),
      );
}

class _Konfeti extends CustomPainter {
  _Konfeti(this.akis) : super(repaint: akis);
  final Animation<double> akis;

  @override
  void paint(Canvas c, Size size) {
    final t = akis.value;
    if (t == 0 || t == 1) return;
    final r = Random(7);
    const renkler = [kAltin, kBakir, kYesil, kMor];
    for (var i = 0; i < 60; i++) {
      final x = r.nextDouble() * size.width;
      final hiz = 0.7 + r.nextDouble();
      final y = -20 + (size.height + 60) * t * hiz;
      c.save();
      c.translate(x + sin(t * 8 + i) * 12, y);
      c.rotate(t * 10 * hiz + i);
      c.drawRect(const Rect.fromLTWH(-4, -2, 8, 5),
          Paint()..color = renkler[i % 4].withValues(alpha: 1 - t * t));
      c.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _Konfeti eski) => false;
}
