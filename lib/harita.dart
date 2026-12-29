import 'package:flutter/material.dart';
import 'ortak.dart';

typedef Yer = ({String ad, double enlem, double boylam, String baslik, String bilgi});

Yer _y(String ad, double e, double b, String baslik, String bilgi) =>
    (ad: ad, enlem: e, boylam: b, baslik: baslik, bilgi: bilgi);

/// İçerik yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
final yerler = <Yer>[
  _y('İstanbul', 41.01, 28.97, '1453: Fetih', 'Fatih Sultan Mehmet 29 Mayıs 1453’te şehri aldı. İstanbul Osmanlı’nın başkenti oldu.'),
  _y('Edirne', 41.68, 26.56, 'Selimiye Camii', 'Mimar Sinan’ın “ustalık eserim” dediği cami 1575’te ibadete açıldı.'),
  _y('Çanakkale', 40.15, 26.41, '1915: Çanakkale', 'Boğazı geçmek isteyen donanma ve ordular durduruldu. Yakındaki Troya antik kenti de ünlüdür.'),
  _y('Bursa', 40.19, 29.06, 'Osmanlı’nın başkenti', 'Orhan Gazi döneminde 1326’da alınan Bursa, devletin ilk önemli başkenti oldu.'),
  _y('Söğüt', 40.02, 30.18, 'Bir beyliğin doğuşu', 'Osman Gazi’nin beyliği bu topraklarda büyümeye başladı.'),
  _y('İzmir', 38.42, 27.14, '9 Eylül 1922', 'Büyük Taarruz’un ardından Türk ordusu İzmir’e girdi.'),
  _y('Efes', 37.94, 27.34, 'Antik liman kenti', 'Dünyanın yedi harikasından biri sayılan Artemis Tapınağı buradaydı.'),
  _y('Sardes', 38.49, 28.04, 'Lidya’nın başkenti', 'Lidyalılar ilk madeni paraları basan toplum olarak bilinir.'),
  _y('Afyon', 38.76, 30.54, '26 Ağustos 1922', 'Büyük Taarruz Afyon Kocatepe’den başlatıldı.'),
  _y('Gordion', 39.65, 31.99, 'Frigya’nın başkenti', 'Kral Midas efsaneleriyle tanınan Friglerin merkeziydi.'),
  _y('Ankara', 39.93, 32.86, '23 Nisan 1920', 'Türkiye Büyük Millet Meclisi açıldı. Ankara 13 Ekim 1923’te başkent oldu.'),
  _y('Konya', 37.87, 32.49, 'Selçuklu başkenti', 'Anadolu Selçuklu Devleti’nin merkeziydi. Mevlana burada yaşadı.'),
  _y('Hattuşa', 40.02, 34.61, 'Hititlerin başkenti', 'Surları ve aslanlı kapısıyla ünlü kent bugünkü Çorum’dadır.'),
  _y('Samsun', 41.29, 36.33, '19 Mayıs 1919', 'Mustafa Kemal Samsun’a çıktı; Millî Mücadele’nin yolu açıldı.'),
  _y('Amasya', 40.65, 35.83, 'Amasya Genelgesi', '22 Haziran 1919’da milletin bağımsızlığını yine milletin azminin kurtaracağı duyuruldu.'),
  _y('Sivas', 39.75, 37.02, 'Sivas Kongresi', '4 Eylül 1919’da toplandı, direniş cemiyetleri birleştirildi.'),
  _y('Erzurum', 39.90, 41.27, 'Erzurum Kongresi', '23 Temmuz 1919’da vatanın bölünmez bütün olduğu ilan edildi.'),
  _y('Malazgirt', 39.14, 42.54, '1071 Zaferi', 'Alp Arslan’ın zaferi Anadolu’nun kapılarını Türklere açtı.'),
  _y('Van', 38.49, 43.38, 'Urartu başkenti', 'Urartuların Tuşpa kenti Van Gölü kıyısındaydı.'),
  _y('Diyarbakır', 37.91, 40.24, 'Cezeri’nin şehri', 'Cezeri otomatik makinelerini Artuklu sarayında yaptı.'),
  _y('Göbeklitepe', 37.22, 38.92, 'Çok eski bir yapı', 'Yaklaşık 11 bin yıl önce dikilen taş sütunlar bilinen en eski anıtsal yapılardandır.'),
];

const yollar = <(String, List<String>)>[
  ('Osmanlı’nın büyümesi', ['Söğüt', 'Bursa', 'Edirne', 'İstanbul']),
  ('Millî Mücadele yolu', ['Samsun', 'Amasya', 'Erzurum', 'Sivas', 'Ankara']),
  ('Büyük Taarruz', ['Afyon', 'İzmir']),
];

const _anadolu = <(double, double)>[
  (29.1, 41.2), (30.5, 41.15), (31.8, 41.45), (33.3, 42.0), (35.1, 42.05), //
  (36.3, 41.35), (38.0, 41.0), (39.7, 41.0), (41.5, 41.55), (42.8, 41.6),
  (43.5, 41.1), (43.7, 40.2), (44.8, 39.7), (44.4, 39.4), (44.3, 38.4),
  (44.8, 37.2), (42.4, 37.1), (40.7, 37.1), (38.0, 36.7), (36.7, 36.8),
  (36.2, 35.9), (35.8, 36.3), (36.2, 36.9), (35.4, 36.6), (34.0, 36.2),
  (32.8, 36.0), (31.7, 36.7), (30.6, 36.8), (30.4, 36.2), (29.1, 36.3),
  (28.0, 36.7), (27.4, 37.0), (27.2, 37.9), (26.3, 38.3), (27.0, 38.5),
  (26.7, 39.3), (26.1, 39.5), (26.2, 40.0), (26.7, 40.4), (27.8, 40.4),
  (29.0, 40.7), (29.9, 40.75), (29.0, 40.95),
];

const _trakya = <(double, double)>[
  (26.1, 40.6), (26.6, 41.35), (26.3, 41.7), (27.0, 42.1), (28.0, 41.95), //
  (29.0, 41.25), (29.0, 41.0), (27.5, 40.95), (26.8, 40.6), (26.2, 40.05),
];

const _boyut = Size(760, 340);

Offset konum(double enlem, double boylam) => Offset(
    (boylam - 25.6) / 19.6 * (_boyut.width - 40) + 20,
    (42.4 - enlem) / 6.7 * (_boyut.height - 40) + 16);

class HaritaSayfasi extends StatefulWidget {
  const HaritaSayfasi({super.key, this.ilkYer});
  final Yer? ilkYer;

  @override
  State<HaritaSayfasi> createState() => _HaritaSayfasiState();
}

class _HaritaSayfasiState extends State<HaritaSayfasi> {
  late Yer? secili = widget.ilkYer;
  int? yol;

  List<Offset> noktalar(int i) => [
        for (final ad in yollar[i].$2)
          for (final y in yerler.where((y) => y.ad == ad))
            konum(y.enlem, y.boylam)
      ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tarih Haritası')),
        body: Govde(cocuklar: [
          const Text('Haritayı sağa sola kaydır, bir yere dokun.',
              style: TextStyle(color: kSoluk)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: ColoredBox(
              color: const Color(0xFFBFE3F5),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox.fromSize(
                  size: _boyut,
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey(yol),
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(seconds: 3),
                    builder: (context, ilerleme, child) => CustomPaint(
                        painter: _HaritaCizer(
                            yol == null ? const [] : noktalar(yol!), ilerleme),
                        child: child),
                    child: Stack(children: [
                      for (final y in yerler) isaret(y),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          const Baslik('Yolları izle'),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < yollar.length; i++)
              ChoiceChip(
                label: Text(yollar[i].$1),
                selected: yol == i,
                onSelected: (s) => setState(() => yol = s ? i : null),
              ),
          ]),
          if (yol != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(yollar[yol!].$2.join(' → ')),
            ),
          const SizedBox(height: 12),
          if (secili != null)
            Kart(
              renk: const Color(0xFFFFF1D6),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${secili!.ad} • ${secili!.baslik}',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    Text(secili!.bilgi, style: const TextStyle(height: 1.5)),
                  ]),
            ),
          const Baslik('Tüm yerler'),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (final y in yerler)
              ChoiceChip(
                label: Text(y.ad),
                selected: secili?.ad == y.ad,
                onSelected: (_) => setState(() => secili = y),
              ),
          ]),
        ]),
      );

  Widget isaret(Yer y) {
    final p = konum(y.enlem, y.boylam);
    final sec = secili?.ad == y.ad;
    return Positioned(
      left: p.dx - 34,
      top: p.dy - 12,
      width: 68,
      child: GestureDetector(
        onTap: () => setState(() => secili = y),
        child: Column(children: [
          Icon(Icons.location_on,
              size: sec ? 24 : 18, color: sec ? kBakir : kMurekkep),
          Text(y.ad,
              maxLines: 1,
              overflow: TextOverflow.visible,
              softWrap: false,
              style: TextStyle(
                  fontSize: sec ? 11 : 9,
                  fontWeight: FontWeight.w800,
                  color: sec ? kBakir : kMurekkep)),
        ]),
      ),
    );
  }
}

class _HaritaCizer extends CustomPainter {
  _HaritaCizer(this.yol, this.ilerleme);
  final List<Offset> yol;
  final double ilerleme;

  @override
  void paint(Canvas c, Size size) {
    for (final sinir in const [_anadolu, _trakya]) {
      final p = Path()
        ..addPolygon([for (final (b, e) in sinir) konum(e, b)], true);
      c.drawPath(p, Paint()..color = const Color(0xFFF3E3BC));
      c.drawPath(
          p,
          Paint()
            ..color = const Color(0xFFB08D57)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
    }
    if (yol.length < 2) return;
    final cizgi = Path()..moveTo(yol.first.dx, yol.first.dy);
    for (final n in yol.skip(1)) {
      cizgi.lineTo(n.dx, n.dy);
    }
    final kalem = Paint()
      ..color = kBakir
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (final m in cizgi.computeMetrics()) {
      c.drawPath(m.extractPath(0, m.length * ilerleme), kalem);
      final uc = m.getTangentForOffset(m.length * ilerleme);
      if (uc != null) c.drawCircle(uc.position, 7, Paint()..color = kAltin);
    }
  }

  @override
  bool shouldRepaint(covariant _HaritaCizer eski) =>
      eski.ilerleme != ilerleme || eski.yol.length != yol.length;
}
