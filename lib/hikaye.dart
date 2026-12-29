import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'hikaye_veri.dart';
import 'hikaye_secim.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'derin_veri.dart';
import 'veri.dart';
import 'sahne_veri.dart';
import 'tekrar.dart';
import 'ses.dart';
import 'video.dart';
import 'yeni_oyunlar.dart' show Sual, sualCoz;

export 'hikaye_veri.dart';

const _resimler = {
  'gunes': Icons.wb_sunny,
  'tahil': Icons.grass,
  'tablet': Icons.grid_on,
  'kalem': Icons.edit,
  'ogrenci': Icons.school,
  'yildiz': Icons.auto_awesome,
  'kitap': Icons.auto_stories,
  'kale': Icons.castle,
  'piramit': Icons.change_history,
  'kalkan': Icons.shield,
  'kilic': Icons.gavel,
  'el': Icons.handshake,
  'dunya': Icons.public,
  'at': Icons.directions_run,
  'cadir': Icons.holiday_village,
  'bayrak': Icons.flag,
  'tas': Icons.view_week,
  'buyutec': Icons.search,
  'ev': Icons.cottage,
  'cark': Icons.settings,
  'su': Icons.water_drop,
  'saat': Icons.hourglass_bottom,
  'zincir': Icons.link,
  'gemi': Icons.sailing,
  'harita': Icons.map,
  'kopru': Icons.architecture,
  'cami': Icons.mosque,
  'kus': Icons.flutter_dash,
  'cicek': Icons.local_florist,
  'meclis': Icons.account_balance,
  'cocuk': Icons.child_care,
  'roket': Icons.rocket_launch,
  'ay': Icons.nightlight_round,
};

/// Filmi olan hikâyeler: ad -> sahne sırasıyla dosyalar. Bu hikâyelerde
/// çizim animasyonu hiç kullanılmaz.
const _videolar = {
  'Fatih’in gemileri': [
    'assets/videolar/fatih-2',
    'assets/videolar/fatih-3',
    'assets/videolar/fatih-4',
    'assets/videolar/fatih-5',
    'assets/videolar/fatih-6',
    'assets/videolar/fatih-7',
  ],
};

String? videoYolu(String baslik, int sahne) {
  final v = _videolar[baslik];
  if (v == null || sahne >= v.length) return null;
  return '${v[sahne]}.mp4';
}

class HikayeSayfasi extends StatelessWidget {
  const HikayeSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final durum = Kapsam.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Canlı Hikâyeler')),
      body: Govde(cocuklar: [
        for (final donem in ['İlk Çağ', 'Orta Çağ', 'Yeni Çağ', 'Yakın Çağ']) ...[
          Baslik(donem),
          for (final h in hikayeler.where((h) => h.donem == donem))
            Satir(
              baslik: h.baslik,
              alt: h.ozet,
              ikon: _resimler[h.sahneler.first.split('|')[1]]!,
              renk: kMor,
              son: durum.yildiz('h:${h.baslik}') > 0
                  ? const Icon(Icons.check_circle, color: kYesil)
                  : null,
              onTap: () => git(context, HikayeOynat(hikaye: h)),
            ),
        ],
      ]),
    );
  }
}

class HikayeOynat extends StatefulWidget {
  const HikayeOynat({super.key, required this.hikaye});
  final Hikaye hikaye;

  @override
  State<HikayeOynat> createState() => _HikayeOynatState();
}

class _HikayeOynatState extends State<HikayeOynat> {
  int sahne = 0, soru = 0, dogru = 0;
  String? secim;
  List<Sual>? sualler;
  Timer? oto;

  /// Sahne numarasına göre verilen tahminler.
  final tahminler = <int, String>{};
  final _secenekler = <int, Sual>{};

  Hikaye get h => widget.hikaye;

  Sual? tahmin(int n) {
    final i = tahminSahneleri.indexOf(n);
    final liste = hikayeTahminleri[h.baslik];
    if (i < 0 || liste == null) return null;
    return _secenekler[n] ??= sualCoz(liste[i], Kapsam.of(context).kademe);
  }

  bool get bekliyor => tahmin(sahne) != null && !tahminler.containsKey(sahne);

  List<Widget> tahminKutusu() {
    final t = tahmin(sahne);
    if (t == null) return const [];
    final verilen = tahminler[sahne];
    return [
      const SizedBox(height: 8),
      Text('Sence? ${t.soru}',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
      const SizedBox(height: 8),
      for (final y in t.secenekler)
        Secenek(
          y,
          sonuc: isaret(y, verilen, t.dogru),
          onTap: verilen != null
              ? null
              : () {
                  cevapSesi(context, y == t.dogru);
                  if (y == t.dogru &&
                      Kapsam.of(context).yildiz('h:${h.baslik}') == 0) {
                    Kapsam.of(context).puanEkle(3);
                  }
                  setState(() => tahminler[sahne] = y);
                },
        ),
    ];
  }

  void sahneyeGit(int n) => setState(() => sahne = n.clamp(0, h.sahneler.length));

  void otoDegistir() {
    setState(() {
      if (oto != null) {
        oto!.cancel();
        oto = null;
        return;
      }
      oto = Timer.periodic(const Duration(seconds: 10), (t) {
        if (sahne >= h.sahneler.length - 1 || bekliyor) {
          t.cancel();
          setState(() => oto = null);
        } else {
          sahneyeGit(sahne + 1);
        }
      });
    });
  }

  @override
  void dispose() {
    oto?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(h.baslik)),
        body: Govde(
            cocuklar:
                sahne < h.sahneler.length ? anlatim() : sorular(context)),
      );

  List<Widget> anlatim() {
    final p = h.sahneler[sahne].split('|');
    final son = sahne == h.sahneler.length - 1;
    final yol = videoYolu(h.baslik, sahne);
    final kademe = Kapsam.of(context).kademe;
    final metin = kademe == 0 ? kisaSahneler[h.baslik]![sahne] : p[3];
    return [
      LinearProgressIndicator(value: (sahne + 1) / h.sahneler.length),
      const SizedBox(height: 12),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: yol == null
            ? Sahne(
                key: ValueKey(sahne), mekan: p[0], ikon: _resimler[p[1]]!)
            : videoKur(yol, videoKaresi(yol)),
      ),
      const SizedBox(height: 14),
      Text('${sahne + 1}. sahne • ${p[2]}',
          style: const TextStyle(
              color: kMurekkep, fontSize: 20, fontWeight: FontWeight.w900)),
      const SizedBox(height: 8),
      Text(metin,
          style: TextStyle(fontSize: kademe == 0 ? 20 : 17, height: 1.55)),
      SesDugmesi(metin, key: ValueKey('ses$sahne')),
      if (kademe == 2 && sahne == 2)
        Kart(
            renk: kVurgu,
            child: Text(liseNotlari[h.baslik]!,
                style: const TextStyle(height: 1.5))),
      if (son && Kapsam.of(context).kademe > 0) ...[
        Baslik(Kapsam.of(context).kademe == 2
            ? 'Tarihçi gözüyle'
            : 'Neden ve sonuç'),
        Kart(
            renk: kVurgu,
            child: Text(
                Kapsam.of(context).kademe == 2
                    ? hikayeDerin[h.baslik]!.$2
                    : hikayeDerin[h.baslik]!.$1,
                style: const TextStyle(fontSize: 16, height: 1.5))),
      ],
      ...tahminKutusu(),
      const SizedBox(height: 16),
      Row(children: [
        IconButton.outlined(
          tooltip: 'Önceki sahne',
          onPressed: sahne == 0 ? null : () => sahneyeGit(sahne - 1),
          icon: const Icon(Icons.arrow_back),
        ),
        const SizedBox(width: 8),
        IconButton.outlined(
          tooltip: oto == null ? 'Kendiliğinden oynat' : 'Durdur',
          onPressed: otoDegistir,
          icon: Icon(oto == null ? Icons.play_arrow : Icons.pause),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FilledButton(
            onPressed: bekliyor ? null : () => sahneyeGit(sahne + 1),
            child: Text(son ? 'Sorulara geç' : 'Sonraki sahne'),
          ),
        ),
      ]),
    ];
  }

  List<Widget> sorular(BuildContext context) {
    final durum = Kapsam.of(context);
    final liste = sualler ??= [
      for (final s in durum.kademe == 2 ? hikayeDerin[h.baslik]!.$3 : h.sorular)
        sualCoz(s, durum.kademe)
    ];
    if (soru >= liste.length) {
      return [
        Sonuc('Hikâye tamamlandı!\n$dogru / ${liste.length} doğru'),
        FilledButton(
          onPressed: () => setState(() {
            sahne = soru = dogru = 0;
            tahminler.clear();
            _secenekler.clear();
            secim = null;
            sualler = null;
          }),
          child: const Text('Baştan izle'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Başka hikâye seç'),
        ),
      ];
    }
    final s = liste[soru];
    return [
      OyunDurumu(
          sol: 'Soru ${soru + 1} / ${liste.length}',
          sag: '$dogru doğru',
          oran: soru / liste.length),
      SoruKarti(s.soru),
      for (final y in s.secenekler)
        Secenek(
          y,
          sonuc: isaret(y, secim, s.dogru),
          onTap: secim != null
              ? null
              : () {
                  cevapSesi(context, y == s.dogru);
                  sualKaydet(context, s, y == s.dogru,
                      cag: caglar.indexOf(h.donem));
                  setState(() {
                    secim = y;
                    if (y == s.dogru) dogru++;
                  });
                  // Puan bir hikâyeden yalnızca ilk tamamlayışta kazanılır.
                  if (y == s.dogru && durum.yildiz('h:${h.baslik}') == 0) {
                    durum.puanEkle(5);
                  }
                },
        ),
      if (secim != null)
        FilledButton(
          onPressed: () {
            setState(() {
              soru++;
              secim = null;
            });
            if (soru == liste.length) {
              durum.hikayeBitti();
              durum.yildizKaydet('h:${h.baslik}', 1);
            }
          },
          child: const Text('Devam'),
        ),
    ];
  }
}

/// Mekâna göre çizilen, bir kez canlanan sahne.
class Sahne extends StatelessWidget {
  const Sahne({super.key, required this.mekan, required this.ikon});
  final String mekan;
  final IconData ikon;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 250,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(seconds: 6),
            builder: (context, t, _) => Stack(children: [
              Positioned.fill(
                  child: CustomPaint(painter: SahneCizer(mekan, t))),
              Align(
                alignment: Alignment(-0.6 + 0.6 * Curves.easeOut.transform(t),
                    0.15 + 0.08 * sin(t * pi * 6)),
                child: Transform.scale(
                  scale: Curves.elasticOut.transform(min(1, t * 4)),
                  child: Icon(ikon,
                      size: 104,
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Colors.black45, blurRadius: 16)
                      ]),
                ),
              ),
            ]),
          ),
        ),
      );
}

class SahneCizer extends CustomPainter {
  SahneCizer(this.mekan, this.t);
  final String mekan;
  final double t;

  static const _gok = {
    'gunduz': [Color(0xFF4A90C8), Color(0xFFBFE3F5)],
    'gece': [Color(0xFF0B1030), Color(0xFF3D2F6B)],
    'deniz': [Color(0xFF2E6F9E), Color(0xFFF2C38B)],
    'dag': [Color(0xFF5B6FA8), Color(0xFFF0B27A)],
    'col': [Color(0xFFD9793B), Color(0xFFF7D79A)],
    'sehir': [Color(0xFF39477A), Color(0xFFE59A7A)],
    'ic': [Color(0xFF4A2E22), Color(0xFF8A5A38)],
  };

  @override
  void paint(Canvas c, Size s) {
    final w = s.width, y = s.height;
    Paint boya(Color r) => Paint()..color = r;
    final r = Offset.zero & s;
    c.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: _gok[mekan]!)
              .createShader(r));

    void tepe(double taban, double yukseklik, double kayma, Color renk) {
      final yol = Path()..moveTo(0, y);
      for (var x = 0.0; x <= w + 8; x += 8) {
        yol.lineTo(x, taban - yukseklik * sin(x / w * pi * 2 + kayma).abs());
      }
      c.drawPath(yol..lineTo(w, y)..close(), boya(renk));
    }

    if (mekan == 'gece') {
      final rast = Random(7);
      for (var i = 0; i < 60; i++) {
        final parlak = 0.4 + 0.6 * sin(t * 12 + i).abs();
        c.drawCircle(Offset(rast.nextDouble() * w, rast.nextDouble() * y * .8),
            1 + rast.nextDouble() * 1.5,
            boya(Colors.white.withValues(alpha: parlak)));
      }
      c.drawCircle(Offset(w * .82, y * .22), 22, boya(const Color(0xFFFFF1C9)));
      tepe(y * .95, 30, 1, const Color(0xFF171A3A));
    } else if (mekan != 'ic') {
      c.drawCircle(Offset(w * .8, y * (.55 - .3 * t)), 28,
          boya(const Color(0xFFFFE08A)));
      // Bulutlar yavaşça kayar.
      for (final (bx, by) in [(.1, .18), (.55, .1)]) {
        final m = Offset(w * bx + 60 * t, y * by);
        for (final (dx, dy, d) in [(0.0, 0.0, 16.0), (18.0, -6.0, 20.0), (38.0, 0.0, 15.0)]) {
          c.drawCircle(m + Offset(dx, dy), d,
              boya(Colors.white.withValues(alpha: .7)));
        }
      }
    }

    switch (mekan) {
      case 'deniz':
        for (var i = 0; i < 3; i++) {
          final yol = Path()..moveTo(0, y);
          for (var x = 0.0; x <= w + 8; x += 8) {
            yol.lineTo(
                x, y * (.66 + .1 * i) + 6 * sin(x / 28 + t * 10 + i * 2));
          }
          c.drawPath(
              yol..lineTo(w, y)..close(),
              boya(Color.lerp(const Color(0xFF2A7FA8), const Color(0xFF0E3A5C),
                  i / 2)!));
        }
      case 'dag':
        tepe(y * .85, 110, .4, const Color(0xFF56628C));
        tepe(y * .95, 60, 2, const Color(0xFF3E6B52));
      case 'col':
        tepe(y * .86, 40, 0, const Color(0xFFD69A4C));
        tepe(y * .97, 36, 1.6, const Color(0xFFB9772F));
      case 'gunduz':
        tepe(y * .88, 34, .8, const Color(0xFF5E9E5B));
        tepe(y * .98, 24, 2.4, const Color(0xFF3F7D48));
      case 'sehir':
        final rast = Random(3);
        for (var x = 0.0; x < w; x += 46) {
          final boy = 40 + rast.nextDouble() * 70;
          c.drawRect(Rect.fromLTWH(x, y - boy, 40, boy),
              boya(const Color(0xFF232849)));
          if (rast.nextBool()) {
            c.drawCircle(
                Offset(x + 20, y - boy), 20, boya(const Color(0xFF232849)));
          }
          c.drawRect(Rect.fromLTWH(x + 15, y - boy + 18, 8, 10),
              boya(const Color(0xFFFFD98A)));
        }
      case 'ic':
        for (final x in [w * .08, w * .84]) {
          c.drawRect(Rect.fromLTWH(x, y * .1, w * .08, y),
              boya(const Color(0xFFD8B98A)));
          c.drawRect(Rect.fromLTWH(x - 6, y * .08, w * .08 + 12, 14),
              boya(const Color(0xFFEBD3A8)));
        }
        c.drawRect(Rect.fromLTWH(0, y * .84, w, y * .16),
            boya(const Color(0xFF2F1B12)));
        c.drawCircle(
            Offset(w / 2, y * .4),
            80 + 8 * sin(t * 25),
            boya(const Color(0xFFFFC766).withValues(alpha: .22)));
    }
  }

  @override
  bool shouldRepaint(SahneCizer old) => old.t != t || old.mekan != mekan;
}
