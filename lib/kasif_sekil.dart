import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'kasif_cizim.dart';

/// Tek bir çizim parçası. [yol] yalnızca M L C Q Z komutları taşır.
/// [renk] 1, 2, 3 ise kıyafetin ana, koyu ve açık rengi kullanılır.
class Sekil {
  const Sekil(this.yol, this.renk,
      {this.renk2, this.kalin = 0, this.saydam = 1});
  final String yol;
  final int renk;
  final int? renk2;
  final double kalin, saydam;
}

enum Hareket {
  sabit,
  don,
  sal,
  ibre,
  kay,
  yuz,
  sag,
  gemi,
  parla,
  alev,
  dalgalan,
  kayan
}

/// Birlikte hareket eden şekiller. [tur] dakikadaki tekrar sayısıdır.
class Katman {
  const Katman(this.hareket, this.sekiller,
      {this.x = 0, this.y = 0, this.guc = 0, this.tur = 0, this.faz = 0});
  final Hareket hareket;
  final List<Sekil> sekiller;
  final double x, y, guc, tur, faz;
}

final _yollar = <Sekil, Path>{};
final _boyalar = <(Sekil, int), Paint>{};
final _parca = RegExp(r'[MLCQZ]|-?\d+(?:\.\d+)?');

Path yolCoz(String yol) {
  final p = Path();
  final n = [for (final m in _parca.allMatches(yol)) m[0]!];
  var i = 0;
  var komut = '';
  double s() => double.parse(n[i++]);
  while (i < n.length) {
    if ('MLCQZ'.contains(n[i])) komut = n[i++];
    switch (komut) {
      case 'M':
        p.moveTo(s(), s());
        komut = 'L';
      case 'L':
        p.lineTo(s(), s());
      case 'Q':
        p.quadraticBezierTo(s(), s(), s(), s());
      case 'C':
        p.cubicTo(s(), s(), s(), s(), s(), s());
      case 'Z':
        p.close();
    }
  }
  return p;
}

/// Sahnenin bütün parçaları tek resimde hazır durur; her karede yollar yeniden
/// çizilmez, yalnızca bu resimden kopyalanır.
class KasifAtlas {
  KasifAtlas._(this.resim, this.yerler);
  final ui.Image resim;

  /// Parça grubu → resimdeki yeri ve sahnedeki yeri.
  final Map<List<Sekil>, (Rect, Rect)> yerler;

  static final _hazir = <String, KasifAtlas>{};

  static KasifAtlas? al(List<int> s, bool kiz, double olcek) {
    final o = (olcek * 4).ceil() / 4;
    final ad = '$s$kiz$o';
    final eski = _hazir.remove(ad);
    if (eski != null) return _hazir[ad] = eski;
    try {
      final yeni = _kur(s, kiz, o);
      // Profil ve Kâşifim sayfası için ikisi yeter.
      if (_hazir.length > 1) _hazir.remove(_hazir.keys.first);
      return _hazir[ad] = yeni;
    } catch (_) {
      return null; // Resim kurulamazsa doğrudan çizilir.
    }
  }

  static KasifAtlas _kur(List<int> s, bool kiz, double o) {
    final cizer = KasifCizer(s, kiz: kiz);
    final gruplar = <List<Sekil>>{
      for (final k in arkaKatmanlari[s[3]]) k.sekiller,
      for (final k in sapkaKatmanlari[s[0]]) k.sekiller,
      for (final k in esyaKatmanlari[s[2]]) k.sekiller,
      sirtSekilleri[s[1]],
      govdeSekilleri[s[1]],
      if (s[1] == 2) pelerinOnSekil,
      bacakSekil,
      boyunSekil,
      basSekil,
      agizSekil,
      kapaliSekil,
      gozSekil,
      bebekSekil,
      solKolSekil,
      sagKolSekil,
      if (kiz) ...[
        kizSacArkaSekil,
        kizKasSekil,
        kizKirpikSekil,
        kupeSekil,
        kizSacSekil,
        kurdeleSekil,
      ] else ...[
        sacArkaSekil,
        kasSekil,
        kirpikSekil,
        sacSekil,
      ],
    }.where((g) => g.isNotEmpty).toList();
    final kutular = {for (final g in gruplar) g: cizer._kutu(g)};
    gruplar.sort((a, b) => kutular[b]!.height.compareTo(kutular[a]!.height));

    // Yüksekten alçağa raflara dizilir; aralarında iki nokta boşluk kalır.
    const en = 2048.0;
    var x = 0.0, y = 0.0, raf = 0.0;
    final yerler = <List<Sekil>, (Rect, Rect)>{};
    for (final g in gruplar) {
      final k = kutular[g]!;
      final w = (k.width * o).ceilToDouble(), h = (k.height * o).ceilToDouble();
      if (x + w > en) {
        x = 0;
        y += raf + 2;
        raf = 0;
      }
      yerler[g] = (
        Rect.fromLTWH(x, y, w, h),
        Rect.fromLTWH(k.left, k.top, w / o, h / o)
      );
      x += w + 2;
      raf = max(raf, h);
    }
    final kayit = ui.PictureRecorder();
    cizer.c = Canvas(kayit);
    for (final MapEntry(key: g, value: (kaynak, hedef)) in yerler.entries) {
      cizer.c
        ..save()
        ..clipRect(kaynak)
        ..translate(kaynak.left, kaynak.top)
        ..scale(o)
        ..translate(-hedef.left, -hedef.top);
      cizer._ciz(g);
      cizer.c.restore();
    }
    final p = kayit.endRecording();
    final resim = p.toImageSync(en.toInt(), (y + raf).ceil());
    p.dispose();
    return KasifAtlas._(resim, yerler);
  }
}

final _kucukler = <String, ui.Image>{};

/// Hareketsiz küçük resimler de bir kez çizilip saklanır.
ui.Image? kasifKucugu(KasifCizer cizer, Size boyut, double oran) {
  final w = (boyut.width * oran).round(), h = (boyut.height * oran).round();
  if (w < 1 || h < 1) return null;
  final ad = '${cizer.s}${cizer.kiz}${cizer.karakter}${cizer.kes}$w.$h';
  final eski = _kucukler.remove(ad);
  if (eski != null) return _kucukler[ad] = eski;
  try {
    final kayit = ui.PictureRecorder();
    cizer.paint(Canvas(kayit), Size(w.toDouble(), h.toDouble()));
    final p = kayit.endRecording();
    final r = p.toImageSync(w, h);
    p.dispose();
    if (_kucukler.length > 60) _kucukler.remove(_kucukler.keys.first);
    return _kucukler[ad] = r;
  } catch (_) {
    return null;
  }
}

/// Kâşif'in 320 x 280 birimlik sahnesi.
class KasifCizer extends CustomPainter {
  KasifCizer(this.s,
      {this.t = 0,
      this.dokun = 0,
      this.parilti = false,
      this.kes = tamSahne,
      this.karakter = true,
      this.kiz = false,
      this.atlas});

  static const tamSahne = Rect.fromLTWH(0, 0, 320, 280);
  static const bas = Rect.fromLTWH(90, 2, 140, 140);

  /// Şapka, kıyafet, eşya, arka plan.
  final List<int> s;

  /// Saniye (0-60) ve dokununca oynayan hareketin ilerlemesi (0-1).
  final double t, dokun;
  final bool parilti, karakter, kiz;
  final KasifAtlas? atlas;

  /// Sahnenin gösterilen bölümü.
  final Rect kes;

  late Canvas c;

  Paint _boya(Sekil k) => _boyalar.putIfAbsent((k, s[1]), () {
        Color r(int x) => Color(x < 4 ? kiyafetRenkleri[s[1]][x - 1] : x)
            .withValues(alpha: k.saydam);
        final p = Paint()
          ..isAntiAlias = true
          ..color = r(k.renk);
        if (k.kalin > 0) {
          p
            ..style = PaintingStyle.stroke
            ..strokeWidth = k.kalin
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round;
        }
        if (k.renk2 != null) {
          p.shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                r(k.renk),
                r(k.renk2!)
              ]).createShader(_yol(k).getBounds());
        }
        return p;
      });

  Path _yol(Sekil k) => _yollar.putIfAbsent(k, () => yolCoz(k.yol));

  Rect _kutu(List<Sekil> l) => [
        for (final k in l) _yol(k).getBounds().inflate(k.kalin / 2 + 1)
      ].reduce((a, b) => a.expandToInclude(b));

  void _ciz(List<Sekil> l, [double gorunur = 1]) {
    final yer = atlas?.yerler[l];
    if (yer != null) {
      c.drawImageRect(
          atlas!.resim,
          yer.$1,
          yer.$2,
          Paint()
            ..filterQuality = FilterQuality.low
            ..color = Color.fromRGBO(0, 0, 0, gorunur));
      return;
    }
    if (gorunur < 1) {
      c.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, gorunur));
      _ciz(l);
      c.restore();
      return;
    }
    for (final k in l) {
      c.drawPath(_yol(k), _boya(k));
    }
  }

  void _grup(VoidCallback yer, VoidCallback ic) {
    c.save();
    yer();
    ic();
    c.restore();
  }

  void _don(double derece, double x, double y) {
    c.translate(x, y);
    c.rotate(derece * pi / 180);
    c.translate(-x, -y);
  }

  void _olcek(double a, double b, double x, double y) {
    c.translate(x, y);
    c.scale(a, b);
    c.translate(-x, -y);
  }

  void _katman(Katman k) {
    final f = t * k.tur / 60 + k.faz;
    final w = sin(2 * pi * f);
    final g = k.guc;
    var gorunur = 1.0;
    if (k.hareket == Hareket.parla) gorunur = 1 - g * (.5 + .5 * w);
    if (k.hareket == Hareket.kayan) {
      final p = f % 1;
      gorunur = p > .12 ? 0 : sin(p / .12 * pi);
    }
    if (gorunur <= 0.01) return;
    c.save();
    switch (k.hareket) {
      case Hareket.sabit || Hareket.parla:
        break;
      case Hareket.don:
        _don(f * 360, k.x, k.y);
      case Hareket.sal:
        _don(g * w, k.x, k.y);
      case Hareket.ibre:
        _don(g * w + g * .4 * sin(6 * pi * f), k.x, k.y);
      case Hareket.kay:
        c.translate(f % 1 * g - 110, 0);
      case Hareket.yuz:
        c.translate(0, g * w);
      case Hareket.sag:
        c.translate(g * w, 0);
      case Hareket.gemi:
        c.translate(0, 1.5 * sin(2 * pi * f + 1));
        _don(g * w, k.x, k.y);
      case Hareket.alev:
        _olcek(1 - g * .5 * w, 1 + g * w, k.x, k.y);
      case Hareket.dalgalan:
        c.translate(k.x, k.y);
        c.skew(0, g * w);
        c.scale(1 - g * .2 * (1 + w), 1);
        c.translate(-k.x, -k.y);
      case Hareket.kayan:
        c.translate(60 - f % 1 * 700, f % 1 * 300 - 10);
    }
    _ciz(k.sekiller, gorunur);
    c.restore();
  }

  /// El sallama açısı: 12 saniyede bir kendiliğinden, bir de dokununca.
  double get _kol {
    double salla(double x) {
      if (x <= 0 || x >= 1) return 0;
      final kalk = Curves.easeInOut
          .transform((x < .5 ? x / .2 : (1 - x) / .2).clamp(0.0, 1.0));
      return kalk * (102 + 14 * sin(x * 8 * pi));
    }

    return max(salla((t % 12 - 1.5) / 2.6), salla(dokun));
  }

  @override
  void paint(Canvas canvas, Size size) {
    c = canvas;
    c.save();
    c.clipRect(Offset.zero & size);
    c.translate(size.width / 2, size.height / 2);
    c.scale(max(size.width / kes.width, size.height / kes.height));
    c.translate(-kes.center.dx, -kes.center.dy);
    arkaKatmanlari[s[3]].forEach(_katman);
    if (karakter) _karakter();
    c.restore();
  }

  void _karakter() {
    // Dokununca iki kez zıplar.
    final z = dokun < .7 ? sin(dokun / .7 * 2 * pi).abs() : 0.0;
    final hop = z * 16;
    final yer = 1 - z * .25;
    _grup(() => _olcek(yer, yer, 160, 254), () => _ciz(const [_golge]));

    final n = sin(2 * pi * t * 16 / 60), b = sin(2 * pi * t * 12 / 60);
    void nefes() => _olcek(1 + .006 * n, 1 + .012 * n, 100, 190);

    c.save();
    c.translate(60, 10 - hop);
    final pelerin = s[1] == 2;
    _grup(pelerin ? () => _don(1.5 * b, 100, 124) : nefes,
        () => _ciz(sirtSekilleri[s[1]]));
    void bas() {
      c.translate(0, -1.2 * n);
      _don(2 * b, 100, 122);
    }

    if (kiz) _grup(bas, () => _ciz(kizSacArkaSekil));
    _ciz(bacakSekil);
    _grup(nefes, () {
      _ciz(boyunSekil);
      _ciz(govdeSekilleri[s[1]]);
      if (pelerin) _ciz(pelerinOnSekil);
    });
    _grup(bas, () {
      if (!kiz) _ciz(sacArkaSekil);
      _ciz(basSekil);
      _ciz(kiz ? kizKasSekil : kasSekil);
      _ciz(agizSekil);
      if (t % 4 > 3.84) {
        _ciz(kapaliSekil);
      } else {
        _ciz(gozSekil);
        _grup(() => c.translate(1.2 * b, 0), () => _ciz(bebekSekil));
        _ciz(kiz ? kizKirpikSekil : kirpikSekil);
      }
      if (kiz) _ciz(kupeSekil);
      _ciz(kiz ? kizSacSekil : sacSekil);
      if (kiz && s[0] == 0) _ciz(kurdeleSekil);
      sapkaKatmanlari[s[0]].forEach(_katman);
    });
    _grup(() {
      c.translate(0, -n);
      _don(_kol + 2 * n, 79, 141);
    }, () => _ciz(solKolSekil));
    _grup(() {
      c.translate(0, -n);
      _don(2.5 * b, 121, 141);
    }, () {
      _ciz(sagKolSekil);
      esyaKatmanlari[s[2]].forEach(_katman);
    });
    c.restore();

    if (parilti && dokun > 0 && dokun < 1) {
      final u = Curves.easeOut.transform(dokun);
      final p = Paint()
        ..color = const Color(0xFFFFE28C).withValues(alpha: 1 - dokun);
      for (var i = 0; i < 12; i++) {
        final a = i * pi / 6;
        final m = Offset(160 + cos(a) * (60 + 70 * u),
            130 + sin(a) * (60 + 60 * u));
        final r = (i.isEven ? 9 : 6) * (1 - dokun * .5);
        c.drawPath(
            Path()
              ..moveTo(m.dx, m.dy - r)
              ..quadraticBezierTo(m.dx, m.dy, m.dx + r, m.dy)
              ..quadraticBezierTo(m.dx, m.dy, m.dx, m.dy + r)
              ..quadraticBezierTo(m.dx, m.dy, m.dx - r, m.dy)
              ..quadraticBezierTo(m.dx, m.dy, m.dx, m.dy - r),
            p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant KasifCizer o) =>
      o.t != t ||
      o.dokun != dokun ||
      o.kes != kes ||
      o.karakter != karakter ||
      o.kiz != kiz ||
      o.atlas != atlas ||
      o.s.join(',') != s.join(',');
}

const _golge = Sekil(
    'M206 254 C206 257.3 185.4 260 160 260 C134.6 260 114 257.3 114 254 '
    'C114 250.7 134.6 248 160 248 C185.4 248 206 250.7 206 254 Z',
    0xFF0B1526,
    saydam: .28);
