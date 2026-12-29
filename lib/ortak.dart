import 'dart:math';
import 'package:flutter/material.dart';

/// Yapımcı imzası.
const kImza = 'MHK Yazılım';

const kMurekkep = Color(0xFF14213D);
const kKagit = Color(0xFFFBF6EC);
const kBakir = Color(0xFFC8553D);
const kAltin = Color(0xFFE9A23B);
const kYesil = Color(0xFF0F766E);
const kMor = Color(0xFF6D4C91);
const kSoluk = Color(0xFF6B7280);

ThemeData tema() => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
          seedColor: kYesil, primary: kMurekkep, surface: kKagit),
      scaffoldBackgroundColor: kKagit,
      appBarTheme: const AppBarTheme(
          backgroundColor: kKagit,
          foregroundColor: kMurekkep,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(
              color: kMurekkep, fontSize: 19, fontWeight: FontWeight.w800)),
      navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: kAltin.withValues(alpha: 0.3)),
      inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none)),
    );

/// Pusula biçimindeki uygulama logosu (web ikonlarıyla aynı çizim).
class Logo extends StatelessWidget {
  const Logo({super.key, this.boyut = 40});
  final double boyut;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(boyut), painter: _LogoCizer());
}

class _LogoCizer extends CustomPainter {
  @override
  void paint(Canvas c, Size size) {
    c.scale(size.width / 100);
    Paint boya(Color r) => Paint()
      ..color = r
      ..isAntiAlias = true;
    c.drawRRect(
        RRect.fromLTRBR(0, 0, 100, 100, const Radius.circular(24)),
        boya(kMurekkep));
    c.drawCircle(
        const Offset(50, 50),
        34,
        boya(kAltin)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.5);
    void ucgen(List<Offset> n, Color r) =>
        c.drawPath(Path()..addPolygon(n, true), boya(r));
    Offset kutup(double aci, double u) =>
        Offset(50 + u * cos(aci), 50 + u * sin(aci));
    for (var i = 0; i < 4; i++) {
      final t = pi / 4 + i * pi / 2;
      ucgen([kutup(t, 27), kutup(t + 1.2, 8), kutup(t - 1.2, 8)], kAltin);
    }
    ucgen(const [Offset(50, 9), Offset(61, 50), Offset(39, 50)], kBakir);
    ucgen(const [Offset(50, 91), Offset(39, 50), Offset(61, 50)], kKagit);
    ucgen(const [Offset(9, 50), Offset(50, 42), Offset(50, 58)], kAltin);
    ucgen(const [Offset(91, 50), Offset(50, 58), Offset(50, 42)], kAltin);
    c.drawCircle(const Offset(50, 50), 6, boya(kMurekkep));
    c.drawCircle(const Offset(50, 50), 2.5, boya(kKagit));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Telefon düzeni; geniş ekranda ortalanır.
class Govde extends StatelessWidget {
  const Govde({super.key, required this.cocuklar});
  final List<Widget> cocuklar;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                children: cocuklar),
          ),
        ),
      );
}

class Kart extends StatelessWidget {
  const Kart(
      {super.key, required this.child, this.onTap, this.renk = Colors.white});
  final Widget child;
  final VoidCallback? onTap;
  final Color renk;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Material(
          color: renk,
          elevation: 1,
          shadowColor: kMurekkep.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        ),
      );
}

class Satir extends StatelessWidget {
  const Satir(
      {super.key,
      required this.baslik,
      required this.alt,
      required this.ikon,
      this.renk = kYesil,
      this.onTap,
      this.son});
  final String baslik, alt;
  final IconData ikon;
  final Color renk;
  final VoidCallback? onTap;
  final Widget? son;

  @override
  Widget build(BuildContext context) => Kart(
        onTap: onTap,
        child: Row(children: [
          CircleAvatar(
              backgroundColor: renk.withValues(alpha: 0.13),
              child: Icon(ikon, color: renk)),
          const SizedBox(width: 14),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(baslik,
                  style: const TextStyle(
                      color: kMurekkep,
                      fontWeight: FontWeight.w700,
                      fontSize: 15)),
              const SizedBox(height: 2),
              Text(alt,
                  style: const TextStyle(color: kSoluk, fontSize: 13)),
            ]),
          ),
          if (son != null) son!,
          if (son == null && onTap != null)
            const Icon(Icons.chevron_right, color: kSoluk),
        ]),
      );
}

class Baslik extends StatelessWidget {
  const Baslik(this.yazi, {super.key});
  final String yazi;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 10),
        child: Text(yazi,
            style: const TextStyle(
                color: kMurekkep, fontSize: 18, fontWeight: FontWeight.w800)),
      );
}

void git(BuildContext context, Widget sayfa) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => sayfa));

typedef Kutu = (String, String, IconData, Color, Widget);

/// Aynı boyda renkli kutular, iki sütun.
class Izgara extends StatelessWidget {
  const Izgara(this.kutular, {super.key});
  final List<Kutu> kutular;

  @override
  Widget build(BuildContext context) => GridView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 168,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10),
      children: [
        for (final (ad, alt, ikon, renk, hedef) in kutular)
          Material(
            color: renk,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => git(context, hedef),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(ikon, size: 40, color: Colors.white),
                      const SizedBox(height: 8),
                      Text(ad,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Flexible(
                        child: Text(alt,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12)),
                      ),
                    ]),
              ),
            ),
          ),
      ],
    );
}
