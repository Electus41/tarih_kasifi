import 'dart:async';
import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'sinir.dart';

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
  _y('Kars', 40.6, 43.1, 'Ani harabeleri', 'Kars yakınındaki Ani, “binbir kilise şehri” diye anılan bir Orta Çağ kentidir.'),
  _y('Trabzon', 41.0, 39.72, 'Sümela Manastırı', 'Kayalara yaslanan manastır ormanlık bir vadiye bakar.'),
  _y('Sinop', 42.02, 35.15, 'Diyojen’in kenti', 'Antik Çağ düşünürü Diyojen Sinop’ta doğdu.'),
  _y('Kayseri', 38.72, 35.48, 'Sinan’ın memleketi', 'Mimar Sinan Kayseri’nin Ağırnas köyünde doğdu. Yakındaki Kültepe’de çok eski yazılı tabletler bulundu.'),
  _y('Gaziantep', 37.07, 37.38, 'Zeugma mozaikleri', 'Fırat kıyısındaki Zeugma’nın mozaikleri Gaziantep’te sergilenir.'),
  _y('Şanlıurfa', 37.16, 38.79, 'Peygamberler şehri', 'Balıklıgöl’ü ve Harran’ın konik kubbeli evleriyle ünlüdür.'),
  _y('Antalya', 36.89, 30.7, 'Aspendos ve Perge', 'Aspendos Tiyatrosu çok iyi korunmuş Roma yapılarındandır.'),
  _y('Bergama', 39.12, 27.18, 'Parşömenin şehri', 'Antik Pergamon büyük kütüphanesiyle tanınırdı.'),
  _y('Milet', 37.53, 27.28, 'Thales’in kenti', 'İlk filozoflardan sayılan Thales Milet’te yaşadı.'),
  _y('Nemrut', 37.98, 38.74, 'Dev taş başlar', 'Kommagene Kralı I. Antiokhos’un anıt mezarı Adıyaman’dadır.'),
  _y('Mardin', 37.31, 40.74, 'Taş şehir', 'Taş evleri ve medreseleriyle farklı kültürlerin buluşma yeridir.'),
  _y('Ahlat', 38.75, 42.48, 'Selçuklu mezar taşları', 'Van Gölü kıyısındaki büyük mezarlık işlemeli taşlarıyla ünlüdür.'),
  _y('Divriği', 39.37, 38.12, 'Ulu Cami ve Darüşşifa', '13. yüzyıl taş işçiliğinin en etkileyici örneklerindendir.'),
  _y('Safranbolu', 41.25, 32.69, 'Konaklar kasabası', 'Osmanlı dönemi evleri korunmuş bir kasabadır.'),
  _y('Troya', 39.96, 26.24, 'Destanların kenti', 'Homeros’un anlattığı savaşla ünlüdür; üst üste birçok yerleşim bulunur.'),
  _y('Çatalhöyük', 37.67, 32.83, 'İlk köylerden', 'Yaklaşık 9 bin yıl önce insanlar burada bitişik evlerde yaşadı.'),
  _y('Bodrum', 37.04, 27.43, 'Mausoleion', 'Dünyanın yedi harikasından biri olan anıt mezar buradaydı.'),
  _y('Kocaeli', 40.77, 29.94, 'Nikomedia', 'Antik Nikomedia, Roma döneminde önemli bir yönetim merkeziydi.'),
];

typedef Yol = ({String ad, List<(String, String)> duraklar});

const yollar = <Yol>[
  (ad: 'Osmanlı’nın büyümesi', duraklar: [
    ('Söğüt', 'Osman Gazi’nin beyliği burada filizlendi.'),
    ('Bursa', '1326: Bursa alındı, başkent oldu.'),
    ('Edirne', 'Rumeli’de Edirne yeni başkent oldu.'),
    ('İstanbul', '1453: İstanbul fethedildi.'),
  ]),
  (ad: 'Millî Mücadele yolu', duraklar: [
    ('Samsun', '19 Mayıs 1919: Yolculuk başladı.'),
    ('Amasya', 'Haziran: Amasya Genelgesi.'),
    ('Erzurum', 'Temmuz: Erzurum Kongresi.'),
    ('Sivas', 'Eylül: Sivas Kongresi.'),
    ('Ankara', 'Aralık: Temsil Heyeti Ankara’ya geldi.'),
  ]),
  (ad: 'Büyük Taarruz', duraklar: [
    ('Afyon', '26 Ağustos 1922: Taarruz başladı.'),
    ('İzmir', '9 Eylül 1922: İzmir’e girildi.'),
  ]),
  (ad: 'Selçukluların Anadolu’su', duraklar: [
    ('Malazgirt', '1071: Kapılar açıldı.'),
    ('Ahlat', 'Ahlat önemli bir Türk merkezi oldu.'),
    ('Sivas', 'Medreseler ve hanlar yükseldi.'),
    ('Kayseri', 'Ticaret yollarının duraklarından biri oldu.'),
    ('Konya', 'Başkent Konya bilim ve sanatla parladı.'),
  ]),
  (ad: 'Antik Ege turu', duraklar: [
    ('Troya', 'Destanların kentinden yola çıkıyoruz.'),
    ('Bergama', 'Parşömen ve büyük kütüphane.'),
    ('Sardes', 'Lidya’da ilk paralar.'),
    ('Efes', 'Artemis Tapınağı’nın kenti.'),
    ('Milet', 'Thales’in merak ettiği sorular.'),
    ('Bodrum', 'Yedi harikadan bir anıt mezar.'),
  ]),
  (ad: 'Sinan’ın izinde', duraklar: [
    ('Kayseri', 'Sinan’ın doğduğu topraklar.'),
    ('İstanbul', 'Şehzade ve Süleymaniye.'),
    ('Edirne', 'Ustalık eseri Selimiye.'),
  ]),
  (ad: 'Uygarlıkların beşiği', duraklar: [
    ('Göbeklitepe', 'Dikili taşlar.'),
    ('Çatalhöyük', 'Bitişik evli ilk yerleşimlerden.'),
    ('Hattuşa', 'Hititlerin başkenti.'),
    ('Gordion', 'Friglerin merkezi.'),
    ('Van', 'Urartuların kalesi.'),
  ]),
];

/// Haritanın gösterdiği alan (derece).
const _bati = 24.9, _dogu = 45.0, _kuzey = 42.3, _guney = 35.6;

Offset konum(double enlem, double boylam, Size boyut) => Offset(
    (boylam - _bati) / (_dogu - _bati) * boyut.width,
    (_kuzey - enlem) / (_kuzey - _guney) * boyut.height);

class HaritaSayfasi extends StatefulWidget {
  const HaritaSayfasi({super.key, this.ilkYer});
  final Yer? ilkYer;

  @override
  State<HaritaSayfasi> createState() => _HaritaSayfasiState();
}

class _HaritaSayfasiState extends State<HaritaSayfasi> {
  late Yer? secili = widget.ilkYer;
  int? yol;
  int durak = 0;
  bool yakin = false, oynuyor = false;
  final kaydirma = ScrollController();
  Timer? sayac;

  Yer yer(String ad) => yerler.firstWhere((y) => y.ad == ad);

  List<(double, double)> noktalar(int i) => [
        for (final (ad, _) in yollar[i].duraklar) (yer(ad).enlem, yer(ad).boylam)
      ];

  @override
  void dispose() {
    sayac?.cancel();
    kaydirma.dispose();
    super.dispose();
  }

  void yolSec(int? i) {
    durdur();
    setState(() {
      yol = i;
      durak = 0;
      secili = i == null ? null : yer(yollar[i].duraklar.first.$1);
    });
    takip();
  }

  void duragaGit(int n) {
    final d = yollar[yol!].duraklar;
    setState(() {
      durak = n.clamp(0, d.length - 1);
      secili = yer(d[durak].$1);
    });
    takip();
    if (durak == d.length - 1) durdur();
  }

  void durdur() {
    sayac?.cancel();
    sayac = null;
    if (mounted && oynuyor) setState(() => oynuyor = false);
  }

  void oynat() {
    if (oynuyor) return durdur();
    if (durak == yollar[yol!].duraklar.length - 1) duragaGit(0);
    setState(() => oynuyor = true);
    sayac = Timer.periodic(const Duration(seconds: 3), (_) => duragaGit(durak + 1));
  }

  /// Yakınlaştırılmış haritada kamera seçili durağı izler.
  void takip() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !kaydirma.hasClients || secili == null) return;
      final en = kaydirma.position.viewportDimension;
      final x = konum(secili!.enlem, secili!.boylam, Size(en * 2.4, 0)).dx;
      kaydirma.animateTo(
          (x - en / 2).clamp(0, kaydirma.position.maxScrollExtent),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut);
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tarih Haritası'), actions: [
          IconButton(
            tooltip: yakin ? 'Tümünü göster' : 'Yakınlaştır',
            icon: Icon(yakin ? Icons.zoom_out : Icons.zoom_in),
            onPressed: () {
              setState(() => yakin = !yakin);
              takip();
            },
          ),
        ]),
        body: Govde(cocuklar: [
          FilledButton.icon(
            onPressed: () => git(context, const YerBulOyunu()),
            icon: const Icon(Icons.travel_explore),
            label: const Text('Haritada Bul oyunu'),
          ),
          const SizedBox(height: 8),
          Text(
              yakin
                  ? 'Haritayı sağa sola kaydır, bir noktaya dokun.'
                  : 'Bir noktaya dokun. Büyütmek için sağ üstteki düğme.',
              style: const TextStyle(color: kSoluk)),
          const SizedBox(height: 8),
          LayoutBuilder(builder: (context, sinirlamalar) {
            final en = sinirlamalar.maxWidth * (yakin ? 2.4 : 1);
            return harita(Size(en, en * 0.56));
          }),
          const SizedBox(height: 10),
          if (secili != null)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (c, a) => FadeTransition(
                  opacity: a,
                  child: SlideTransition(
                      position: Tween(
                              begin: const Offset(0.15, 0), end: Offset.zero)
                          .animate(a),
                      child: c)),
              child: Kart(
                key: ValueKey(secili!.ad),
                renk: const Color(0xFFFFF1D6),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${secili!.ad} • ${secili!.baslik}',
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 6),
                        Text(secili!.bilgi,
                            style: const TextStyle(height: 1.5)),
                      ]),
                ),
              ),
            ),
          if (yol != null) ...[
            Kart(
              renk: kMurekkep,
              child: Column(children: [
                Text(
                    'Durak ${durak + 1} / ${yollar[yol!].duraklar.length}: ${yollar[yol!].duraklar[durak].$2}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, height: 1.4)),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  IconButton(
                    tooltip: 'Önceki durak',
                    color: Colors.white,
                    onPressed: durak == 0 ? null : () => duragaGit(durak - 1),
                    icon: const Icon(Icons.skip_previous),
                  ),
                  IconButton(
                    tooltip: oynuyor ? 'Durdur' : 'Yolculuğu oynat',
                    color: kAltin,
                    iconSize: 44,
                    onPressed: oynat,
                    icon: Icon(oynuyor ? Icons.pause_circle : Icons.play_circle),
                  ),
                  IconButton(
                    tooltip: 'Sonraki durak',
                    color: Colors.white,
                    onPressed: durak == yollar[yol!].duraklar.length - 1
                        ? null
                        : () => duragaGit(durak + 1),
                    icon: const Icon(Icons.skip_next),
                  ),
                ]),
              ]),
            ),
          ],
          const Baslik('Yolculuklar'),
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < yollar.length; i++)
              ChoiceChip(
                label: Text(yollar[i].ad),
                selected: yol == i,
                onSelected: (s) => yolSec(s ? i : null),
              ),
          ]),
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

  /// Üst üste binmeyen adlar yazılır; seçili yerin adı her zaman görünür.
  Set<String> gorunenAdlar(Size boyut) {
    final dolu = <Rect>[
      for (final y in yerler)
        Rect.fromCircle(center: konum(y.enlem, y.boylam, boyut), radius: 4)
    ];
    final sonuc = <String>{};
    for (final y in [if (secili != null) secili!, ...yerler]) {
      final p = konum(y.enlem, y.boylam, boyut);
      final alan =
          Rect.fromLTWH(p.dx - y.ad.length * 3, p.dy + 5, y.ad.length * 6, 12);
      if (y.ad != secili?.ad && dolu.any(alan.overlaps)) continue;
      dolu.add(alan);
      sonuc.add(y.ad);
    }
    return sonuc;
  }

  Widget harita(Size boyut) {
    final adlar = gorunenAdlar(boyut);
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: ColoredBox(
        color: const Color(0xFFBFE3F5),
        child: ScrollConfiguration(
          // Bilgisayarda fareyle de sürüklenebilsin.
          behavior: ScrollConfiguration.of(context)
              .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
          child: SingleChildScrollView(
            controller: kaydirma,
            scrollDirection: Axis.horizontal,
            child: SizedBox.fromSize(
              size: boyut,
              child: TweenAnimationBuilder<double>(
                key: ValueKey(yol),
                // Yol, seçili durağa kadar yumuşakça uzar.
                tween: Tween(begin: 0, end: durak.toDouble()),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeInOut,
                builder: (context, ilerleme, child) => CustomPaint(
                    painter: _HaritaCizer(
                        yol == null ? const [] : noktalar(yol!), ilerleme),
                    child: child),
                child: Stack(clipBehavior: Clip.none, children: [
                  if (secili != null) halka(secili!, boyut),
                  for (final y in yerler) isaret(y, boyut, adlar.contains(y.ad)),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Seçili yerin çevresinde bir kez yayılan halka.
  Widget halka(Yer y, Size boyut) {
    final p = konum(y.enlem, y.boylam, boyut);
    return Positioned(
      left: p.dx - 24,
      top: p.dy - 24,
      child: IgnorePointer(
        child: TweenAnimationBuilder<double>(
          key: ValueKey('halka-${y.ad}'),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1400),
          builder: (context, t, _) => Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            child: Container(
              width: 12 + 36 * t,
              height: 12 + 36 * t,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: kBakir.withValues(alpha: 1 - t), width: 3)),
            ),
          ),
        ),
      ),
    );
  }

  Widget isaret(Yer y, Size boyut, bool adiGorunsun) {
    final p = konum(y.enlem, y.boylam, boyut);
    final sec = secili?.ad == y.ad;
    return Positioned(
      left: p.dx - 32,
      top: p.dy - 10,
      width: 64,
      child: GestureDetector(
        behavior: HitTestBehavior.deferToChild,
        onTap: () => setState(() => secili = y),
        child: Column(children: [
          Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            color: Colors.transparent,
            child: Container(
              width: sec ? 14 : 8,
              height: sec ? 14 : 8,
              decoration: BoxDecoration(
                  color: sec ? kBakir : kMurekkep,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5)),
            ),
          ),
          if (adiGorunsun)
            Text(y.ad,
                maxLines: 1,
                overflow: TextOverflow.visible,
                softWrap: false,
                style: TextStyle(
                    fontSize: sec ? 11 : 9,
                    height: 1.1,
                    fontWeight: FontWeight.w800,
                    color: sec ? kBakir : kMurekkep)),
        ]),
      ),
    );
  }
}

class _HaritaCizer extends CustomPainter {
  _HaritaCizer(this.yol, this.ilerleme);
  final List<(double, double)> yol;
  /// Kaçıncı durağa gelindiği (ara değerler iki durak arasıdır).
  final double ilerleme;

  @override
  void paint(Canvas c, Size size) {
    for (final sinir in sinirlar) {
      final p = Path()
        ..addPolygon([for (final (b, e) in sinir) konum(e, b, size)], true);
      c.drawPath(p, Paint()..color = const Color(0xFFF3E3BC));
      c.drawPath(
          p,
          Paint()
            ..color = const Color(0xFFB08D57)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5);
    }
    if (yol.length < 2) return;
    final n = [for (final (e, b) in yol) konum(e, b, size)];
    final kalem = Paint()
      ..color = kBakir
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    var uc = n.first;
    for (var i = 1; i < n.length && i - 1 < ilerleme; i++) {
      uc = Offset.lerp(n[i - 1], n[i], (ilerleme - (i - 1)).clamp(0, 1))!;
      c.drawLine(n[i - 1], uc, kalem);
    }
    c.drawCircle(uc, 8, Paint()..color = kAltin);
  }

  @override
  bool shouldRepaint(covariant _HaritaCizer eski) =>
      eski.ilerleme != ilerleme || eski.yol.length != yol.length;
}

/// Sorulan yeri haritada bulma oyunu.
class YerBulOyunu extends StatefulWidget {
  const YerBulOyunu({super.key});

  @override
  State<YerBulOyunu> createState() => _YerBulOyunuState();
}

class _YerBulOyunuState extends State<YerBulOyunu> {
  static const tur = 10;
  late List<Yer> sorular = karistir();
  List<Yer> secenekler = const [];
  int no = 0, dogru = 0;
  Yer? secim;

  List<Yer> karistir() => ([...yerler]..shuffle()).take(tur).toList();

  /// Doğru yer ve ondan uzakta üç yer haritada harfle gösterilir.
  List<Yer> sec(Yer hedef) {
    final uzak = [...yerler]..shuffle();
    final sonuc = [hedef];
    for (final y in uzak) {
      if (sonuc.length == 4) break;
      if (sonuc.every((s) =>
          (s.boylam - y.boylam).abs() + (s.enlem - y.enlem).abs() > 2.5)) {
        sonuc.add(y);
      }
    }
    return sonuc..shuffle();
  }

  void cevapla(Yer y) {
    if (secim != null) return;
    final bildi = y == sorular[no];
    cevapSesi(context, bildi);
    if (bildi) Kapsam.of(context).puanEkle(5);
    setState(() {
      secim = y;
      if (bildi) dogru++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bitti = no >= sorular.length;
    if (!bitti && secenekler.isEmpty) secenekler = sec(sorular[no]);
    return Scaffold(
      appBar: AppBar(title: const Text('Haritada Bul')),
      body: Govde(cocuklar: [
        if (bitti) ...[
          Kutlama(ikon: Icons.map, basari: dogru >= 6),
          Text('$dogru / $tur doğru • +${dogru * 5} puan',
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => setState(() {
              sorular = karistir();
              secenekler = const [];
              secim = null;
              no = dogru = 0;
            }),
            child: const Text('Tekrar oyna'),
          ),
        ] else ...[
          Text('${no + 1} / $tur • “${sorular[no].baslik}” hangi noktada?',
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          LayoutBuilder(builder: (context, c) {
            final boyut = Size(c.maxWidth, c.maxWidth * 0.56);
            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: ColoredBox(
                color: const Color(0xFFBFE3F5),
                child: CustomPaint(
                  size: boyut,
                  painter: _HaritaCizer(const [], 0),
                  child: SizedBox.fromSize(
                    size: boyut,
                    child: Stack(clipBehavior: Clip.none, children: [
                      for (var i = 0; i < secenekler.length; i++)
                        isaret(secenekler[i], 'ABCD'[i], boyut),
                    ]),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),
          Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
            for (var i = 0; i < secenekler.length; i++)
              ActionChip(
                label: Text(secim == null
                    ? 'ABCD'[i]
                    : '${'ABCD'[i]}: ${secenekler[i].ad}'),
                onPressed: () => cevapla(secenekler[i]),
              ),
          ]),
          if (secim != null) ...[
            const SizedBox(height: 10),
            Kart(
              renk: secim == sorular[no]
                  ? const Color(0xFFCDEBDD)
                  : const Color(0xFFF6D3CC),
              child: Text(
                  '${secim == sorular[no] ? 'Doğru!' : 'Doğrusu ${sorular[no].ad}.'} ${sorular[no].bilgi}',
                  textAlign: TextAlign.center),
            ),
            FilledButton(
              onPressed: () => setState(() {
                no++;
                secim = null;
                secenekler = const [];
              }),
              child: const Text('Devam et'),
            ),
          ],
        ],
      ]),
    );
  }

  Widget isaret(Yer y, String harf, Size boyut) {
    final p = konum(y.enlem, y.boylam, boyut);
    final renk = secim == null
        ? kMurekkep
        : y == sorular[no]
            ? kYesil
            : y == secim
                ? kBakir
                : kSoluk;
    return Positioned(
      left: p.dx - 13,
      top: p.dy - 13,
      child: GestureDetector(
        onTap: () => cevapla(y),
        child: CircleAvatar(
            radius: 13,
            backgroundColor: renk,
            child: Text(harf,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w900))),
      ),
    );
  }
}
