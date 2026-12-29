import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'kasif_sekil.dart';
import 'ortak.dart';

typedef Parca = (String, int);

const kasifBolumleri = ['Şapka', 'Kıyafet', 'Eşya', 'Arka plan'];

/// Her bölümün parçaları: ad ve açılmak için gereken toplam puan.
const kasifParcalari = <List<Parca>>[
  [
    ('Şapkasız', 0),
    ('Kasket', 0),
    ('Kâşif şapkası', 50),
    ('Fes', 150),
    ('Miğfer', 300),
    ('Taç', 600),
  ],
  [
    ('Yeşil', 0),
    ('Bakır', 0),
    ('Mor', 40),
    ('Altın', 100),
    ('Lacivert', 200),
    ('Kırmızı kaftan', 400),
  ],
  [
    ('Eşyasız', 0),
    ('Pusula', 30),
    ('Parşömen', 120),
    ('Dürbün', 250),
    ('Kupa', 500),
  ],
  [
    ('Gökyüzü', 0),
    ('Çöl', 80),
    ('Gece', 180),
    ('Deniz', 350),
    ('Kale', 700),
  ],
];

/// Testlerde sürekli hareketi durdurur.
bool kasifHareketli = true;

/// Kâşif'in hareketsiz görünüşü; bulunduğu alanı doldurur.
class KasifKucuk extends StatelessWidget {
  const KasifKucuk(this.secim,
      {super.key,
      this.kiz = false,
      this.kes = KasifCizer.bas,
      this.karakter = true});
  final List<int> secim;
  final bool kiz, karakter;
  final Rect kes;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, k) {
        final cizer = KasifCizer(List.of(secim),
            kes: kes, kiz: kiz, karakter: karakter);
        final oran =
            min(MediaQuery.maybeDevicePixelRatioOf(context) ?? 1.0, 3.0);
        final r = kasifKucugu(cizer, k.biggest, oran);
        return r == null
            ? CustomPaint(size: k.biggest, painter: cizer)
            : RawImage(
                image: r,
                width: k.maxWidth,
                height: k.maxHeight,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.low);
      });
}

/// Çocuğun giydirdiği karakterin küçük, hareketsiz resmi.
class KasifResmi extends StatelessWidget {
  const KasifResmi(this.secim, {super.key, this.boyut = 44, this.kiz = false});
  final List<int> secim;
  final bool kiz;
  final double boyut;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(boyut / 4),
        child: SizedBox.square(
            dimension: boyut, child: KasifKucuk(secim, kiz: kiz)),
      );
}

/// Canlı sahne: karakter nefes alır, göz kırpar, el sallar; dokununca zıplar.
class KasifSahnesi extends StatefulWidget {
  const KasifSahnesi(this.secim,
      {super.key,
      this.kes = KasifCizer.tamSahne,
      this.kose = 24,
      this.kiz = false});
  final List<int> secim;
  final bool kiz;
  final Rect kes;
  final double kose;

  @override
  State<KasifSahnesi> createState() => _KasifSahnesiState();
}

class _KasifSahnesiState extends State<KasifSahnesi> {
  /// Saniyede 30 kare göze akıcı gelir ve telefonu yormaz.
  static const _hiz = 30;
  static const _dokunSuresi = 1.7 * _hiz;
  final _kare = ValueNotifier(0);
  Timer? _saat;
  int? _dokunma; // Dokunulan kare.
  bool _parilti = false;
  String get _hal => '${widget.kiz}${widget.secim.join(',')}';
  late var _son = _hal;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Üstüne başka sayfa açılınca ya da hareket azaltılınca durur.
    final oynasin = kasifHareketli &&
        TickerMode.of(context) &&
        !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    if (!oynasin) {
      _saat?.cancel();
      _saat = null;
    } else if (_saat == null) {
      final ilk = _kare.value;
      _saat = Timer.periodic(const Duration(microseconds: 1000000 ~/ _hiz),
          (s) => _kare.value = ilk + s.tick);
    }
  }

  @override
  void didUpdateWidget(KasifSahnesi eski) {
    super.didUpdateWidget(eski);
    if (_hal != _son) {
      _son = _hal;
      _oyna(true);
    }
  }

  void _oyna(bool parilti) {
    if (_saat == null) return;
    _parilti = parilti;
    _dokunma = _kare.value;
  }

  @override
  void dispose() {
    _saat?.cancel();
    _kare.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Kâşif karakterin. Dokununca el sallar.',
        image: true,
        child: GestureDetector(
          onTap: () => _oyna(false),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.kose),
            child: AspectRatio(
              aspectRatio: widget.kes.width / widget.kes.height,
              child: RepaintBoundary(
                child: LayoutBuilder(builder: (context, k) {
                  final secim = List.of(widget.secim);
                  final oran =
                      MediaQuery.maybeDevicePixelRatioOf(context) ?? 1.0;
                  final atlas = KasifAtlas.al(secim, widget.kiz,
                      min(k.maxWidth / widget.kes.width * oran, 2.5));
                  return ValueListenableBuilder<int>(
                    valueListenable: _kare,
                    builder: (_, n, __) {
                      final d = _dokunma == null
                          ? 0.0
                          : (n - _dokunma!) / _dokunSuresi;
                      return CustomPaint(
                        size: k.biggest,
                        painter: KasifCizer(secim,
                            t: n % (60 * _hiz) / _hiz,
                            dokun: d < 1 ? d : 0,
                            parilti: _parilti,
                            kes: widget.kes,
                            kiz: widget.kiz,
                            atlas: atlas),
                      );
                    },
                  );
                }),
              ),
            ),
          ),
        ),
      );
}

/// Girişte kız ya da erkek kâşif seçtiren iki resimli kart.
class KasifSecimi extends StatelessWidget {
  const KasifSecimi({super.key, required this.kiz, required this.secildi});
  final bool? kiz;
  final ValueChanged<bool> secildi;

  @override
  Widget build(BuildContext context) => Row(children: [
        for (final k in const [true, false]) ...[
          if (!k) const SizedBox(width: 12),
          Expanded(
            child: Semantics(
              button: true,
              selected: kiz == k,
              child: Material(
                color: kiz == k ? kVurgu : Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                    side: BorderSide(
                        color: kiz == k
                            ? kAltin
                            : kMurekkep.withValues(alpha: .15),
                        width: kiz == k ? 3 : 1)),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => secildi(k),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(9, 9, 9, 11),
                    child: Column(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: AspectRatio(
                          aspectRatio: 1.1,
                          child: KasifKucuk(
                              k ? const [0, 0, 0, 0] : const [1, 0, 0, 0],
                              kiz: k),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(k ? 'Kız' : 'Erkek',
                          style: const TextStyle(
                              color: kMurekkep,
                              fontSize: 16,
                              fontWeight: FontWeight.w800)),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ]);
}

class KasifSayfasi extends StatefulWidget {
  const KasifSayfasi({super.key});

  @override
  State<KasifSayfasi> createState() => _KasifSayfasiState();
}

class _KasifSayfasiState extends State<KasifSayfasi> {
  int bolum = 0;

  /// Küçük resimde sahnenin hangi yanı görünsün.
  static const _kesit = [
    Rect.fromLTWH(87, 0, 146, 130),
    Rect.fromLTWH(87, 120, 146, 130),
    Rect.fromLTWH(166, 94, 108, 96),
    KasifCizer.tamSahne,
  ];

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final acik = [
      for (final b in kasifParcalari) ...b.where((p) => p.$2 <= d.puan)
    ].length;
    final toplam = [for (final b in kasifParcalari) ...b].length;
    return Scaffold(
      appBar: AppBar(title: const Text('Kâşifim')),
      body: Govde(cocuklar: [
        Center(
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: KasifSahnesi(d.kasif, kiz: d.kiz)),
        ),
        const SizedBox(height: 10),
        Ozet('$acik / $toplam parça açık'),
        const Aciklama(
            'Puan topladıkça yeni parçalar açılır. Puanın harcanmaz.'),
        const SizedBox(height: 8),
        SegmentedButton<bool>(
          emptySelectionAllowed: true,
          segments: const [
            ButtonSegment(value: true, label: Text('Kız')),
            ButtonSegment(value: false, label: Text('Erkek')),
          ],
          selected: {if (d.aktif?.kiz != null) d.kiz},
          onSelectionChanged: (s) {
            if (s.isNotEmpty) d.kizSec(s.first);
          },
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (var b = 0; b < kasifBolumleri.length; b++)
            ChoiceChip(
              label: Text(kasifBolumleri[b]),
              selected: bolum == b,
              onSelected: (_) => setState(() => bolum = b),
            ),
        ]),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, k) {
          final sutun = (k.maxWidth / 120).floor().clamp(3, 6);
          final en = (k.maxWidth - (sutun - 1) * 10) / sutun;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (var i = 0; i < kasifParcalari[bolum].length; i++)
              SizedBox(width: en, child: _parca(d, i)),
          ]);
        }),
      ]),
    );
  }

  Widget _parca(Durum d, int i) {
    final (ad, puan) = kasifParcalari[bolum][i];
    final kilitli = puan > d.puan;
    final secili = d.kasif[bolum] == i;
    return Semantics(
      button: true,
      selected: secili,
      enabled: !kilitli,
      child: Material(
        color: secili ? kVurgu : Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(
                color: secili ? kAltin : kMurekkep.withValues(alpha: .15),
                width: secili ? 2.5 : 1)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: kilitli
              ? null
              : () => d.kasifSec(bolum, i),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(7, 7, 7, 9),
            child: Column(children: [
              Stack(alignment: Alignment.center, children: [
                Opacity(
                  opacity: kilitli ? .35 : 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 1.12,
                      child: KasifKucuk(List.of(d.kasif)..[bolum] = i,
                          kes: _kesit[bolum],
                          karakter: bolum != 3,
                          kiz: d.kiz),
                    ),
                  ),
                ),
                if (kilitli)
                  const CircleAvatar(
                      radius: 16,
                      backgroundColor: kMurekkep,
                      child: Icon(Icons.lock, size: 17, color: Colors.white)),
              ]),
              const SizedBox(height: 7),
              Text(kilitli ? '$ad • $puan' : ad,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 12.5,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: kilitli ? kSoluk : kMurekkep)),
            ]),
          ),
        ),
      ),
    );
  }
}
