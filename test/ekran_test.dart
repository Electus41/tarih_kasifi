// Bütün sayfaları telefon boyutunda açar, taşma olmadığını denetler ve
// resimlerini build/ekranlar klasörüne yazar.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarih_kasifi/aile.dart';
import 'package:tarih_kasifi/basarimlar.dart';
import 'package:tarih_kasifi/cag_finali.dart';
import 'package:tarih_kasifi/canli_oyunlar.dart';
import 'package:tarih_kasifi/durum.dart';
import 'package:tarih_kasifi/ebeveyn.dart';
import 'package:tarih_kasifi/efekt.dart';
import 'package:tarih_kasifi/gizlilik.dart';
import 'package:tarih_kasifi/gorev.dart';
import 'package:tarih_kasifi/gorev_parcalari.dart';
import 'package:tarih_kasifi/gun.dart';
import 'package:tarih_kasifi/haftalik.dart';
import 'package:tarih_kasifi/harita.dart';
import 'package:tarih_kasifi/hikaye.dart';
import 'package:tarih_kasifi/karar.dart';
import 'package:tarih_kasifi/kasif.dart';
import 'package:tarih_kasifi/kasif_sekil.dart';
import 'package:tarih_kasifi/kelime.dart';
import 'package:tarih_kasifi/kisiler.dart';
import 'package:tarih_kasifi/kissa.dart';
import 'package:tarih_kasifi/koleksiyon.dart';
import 'package:tarih_kasifi/main.dart';
import 'package:tarih_kasifi/muze_servisi.dart';
import 'package:tarih_kasifi/muzeler.dart';
import 'package:tarih_kasifi/okul.dart';
import 'package:tarih_kasifi/ders_veri.dart';
import 'package:tarih_kasifi/ortak.dart';
import 'package:tarih_kasifi/oyun_ortak.dart';
import 'package:tarih_kasifi/oyunlar.dart';
import 'package:tarih_kasifi/ozel_gun.dart';
import 'package:tarih_kasifi/pasaport.dart';
import 'package:tarih_kasifi/profil.dart';
import 'package:tarih_kasifi/rapor.dart';
import 'package:tarih_kasifi/sayac.dart';
import 'package:tarih_kasifi/sayfalar.dart';
import 'package:tarih_kasifi/serit.dart';
import 'package:tarih_kasifi/sertifika.dart';
import 'package:tarih_kasifi/tekrar.dart';
import 'package:tarih_kasifi/veri.dart';
import 'package:tarih_kasifi/wiki.dart';
import 'package:tarih_kasifi/yaris.dart';
import 'package:tarih_kasifi/yarisma.dart';
import 'package:tarih_kasifi/yedek.dart';
import 'package:tarih_kasifi/yeni_oyunlar.dart';
import 'package:tarih_kasifi/zaman_makinesi.dart';

Future<void> yaziTipleri() async {
  final ikon = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await ikon.load();
  final kok = Platform.environment['FLUTTER_ROOT'];
  if (kok == null) return;
  final yazi = FontLoader('Roboto');
  for (final ad in ['Regular', 'Medium', 'Bold', 'Black']) {
    final f = File('$kok/bin/cache/artifacts/material_fonts/Roboto-$ad.ttf');
    if (!f.existsSync()) return;
    yazi.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
  }
  await yazi.load();
}

void main() {
  final klasor = Directory('build/ekranlar');
  setUp(() => kasifHareketli = false);
  setUpAll(() async {
    await yaziTipleri();
    klasor.createSync(recursive: true);
  });

  final g = gunNo();
  String kayit(int kademe) => jsonEncode([
        {
          'ad': 'Zeynep',
          'kiz': true,
          'kademe': kademe,
          'puan': 420,
          'seri': 5,
          'sonGun': g,
          'kasif': [2, 3, 1, 3],
          'cagDogru': [8, 3, 12, 20],
          'cagToplam': [10, 12, 15, 22],
          'gunler': {
            for (var i = 0; i < 7; i++) '${g - i}': 300 + i * 260
          },
          'soruGunleri': {'$g': 14},
          'yildizlar': {'0': 3, '1': 2, '2': 1, 'final-0': 1, 'karar-0': 6},
          'yanlislar': {
            'Sümerler hangi yazıyı kullandı?|Çivi yazısı|Latin alfabesi|Braille|Mors':
                [0, g, 0],
            'Malazgirt’te zafer kazanan sultan kimdir?|Alp Arslan|Melikşah|Osman Gazi|Tuğrul Bey':
                [0, g, 1],
          },
          'favoriler': ['Malazgirt Zaferi', 'damga:Kocaeli'],
        },
        {'ad': 'Ali Kemal', 'kademe': 0, 'puan': 150},
      ]);

  Future<Durum> hazirla(int kademe) async {
    SharedPreferences.setMockInitialValues(
        {'profiller': kayit(kademe), 'tanitildi': true, 'sinir': 60});
    vikiGetir = (ay, gun, tur) async => [
          (yil: 1915, metin: 'Örnek kayıt: $gun. günün olayı burada anlatılır.')
        ];
    onayliGetir = () async => {};
    muzeGetir = (il) async => [(ad: '$il Kent Müzesi', konum: '1,2')];
    anlatimGetir = (ad) async => ['Örnek anlatım.'];
    efektCal = (_) async {};
    final d = Durum();
    await d.yukle();
    return d;
  }

  Future<void> resim(WidgetTester tester, String ad) async {
    await tester.runAsync(() async {
      final v = tester.binding.renderViews.first;
      final katman = v.debugLayer! as OffsetLayer;
      final r = await katman.toImage(
          Offset.zero & (v.size * tester.view.devicePixelRatio));
      final b = await r.toByteData(format: ui.ImageByteFormat.png);
      File('${klasor.path}/$ad.png')
          .writeAsBytesSync(b!.buffer.asUint8List());
      r.dispose();
    });
  }

  final sayfalar = <String, Widget>{
    '01-kabuk': const Kabuk(),
    '02-kesfet': const Scaffold(body: KesfetEkrani()),
    '03-oyunlar': const Scaffold(body: OyunEkrani()),
    '04-okul': const Scaffold(body: OkulEkrani()),
    '05-muzeler': const Scaffold(body: MuzeEkrani()),
    '06-profil': const Scaffold(body: ProfilEkrani()),
    '07-yanlislarim': const TekrarSayfasi(),
    '08-unite': UniteSayfasi(unite: uniteler[5]),
    '09-yaris': const YarisSayfasi(),
    '10-kasif': const KasifSayfasi(),
    '11-ozelgunler': const OzelGunlerSayfasi(),
    '12-ozelgun': OzelGunSayfasi(gun: ozelGunler[4]),
    '13-ozelkart': Scaffold(
        body: Govde(cocuklar: [
      for (final o in ozelGunler) OzelGunKarti(o),
    ])),
    '14-sertifika': const SertifikaSayfasi(cag: 1),
    '15-yedek': const YedekSayfasi(),
    '16-aile': const AileSayfasi(),
    '17-basarim': const BasarimSayfasi(),
    '18-kartlar': const KoleksiyonSayfasi(),
    '19-gizlilik': const GizlilikSayfasi(),
    '20-yolculuk': const YolculukSayfasi(),
    '21-bolum': const BolumSayfasi(no: 3),
    '22-final': const FinalSayfasi(cag: 0),
    '23-sirala': oyunSayfasi('Zaman çizgisi',
        [SiralaGorevi(cag: 2, bitti: () {})]),
    '24-esya': oyunSayfasi('Eşya avı', [EsyaAvi(cag: 2, bitti: () {})]),
    '25-yarisma': const YarismaOyunu(),
    '26-yildirim': const YildirimOyunu(),
    '27-hafiza': const HafizaOyunu(),
    '28-dedektif': const DedektifOyunu(),
    '29-kronoloji': const KronolojiOyunu(),
    '30-duello': const DuelloOyunu(),
    '31-zamanmakinesi': const ZamanMakinesi(),
    '32-hangiyil': const YilOyunu(),
    '33-siralama': const SiralamaOyunu(),
    '34-eslestirme': const EslestirmeOyunu(),
    '35-kelime': const KelimeOyunu(),
    '36-karar': const KararSayfasi(),
    '37-senaryo': const SenaryoSayfasi(no: 9),
    '38-harita': const HaritaSayfasi(),
    '39-haritabul': const YerBulOyunu(),
    '40-hikayeler': const HikayeSayfasi(),
    '41-hikaye': HikayeOynat(hikaye: hikayeler[0]),
    '42-kissalar': const KissaSayfasi(),
    '43-kissa': KissaDetay(kissa: kissalar[2]),
    '44-kisiler': const KisilerSayfasi(),
    '45-kisi': KisiSayfasi(kisi: kisiler[13]),
    '46-olay': OlaySayfasi(olay: olaylar[22]),
    '47-tunel': const ZamanTuneli(),
    '48-serit': const SeritSayfasi(),
    '49-gun': GunSayfasi(tarih: DateTime(2024, 3, 18)),
    '50-il': const IlSayfasi(il: 'Kocaeli'),
    '51-pasaport': const PasaportSayfasi(),
    '52-gununsorusu': const SoruSayfasi(),
    '53-haftalik': const HaftalikSayfasi(),
    '54-ebeveyn': const EbeveynSayfasi(),
    '55-rapor': Builder(
        builder: (c) => RaporSayfasi(profil: Kapsam.of(c).aktif!)),
    '56-karsilama': const Karsilama(),
    '57-sonuc': oyunSayfasi('Sonuç', const [
      Sonuc('8 / 12 doğru • 145 puan', alt: 'Unvan: Bilge yarışmacı'),
    ]),
  };

  Future<void> ac(WidgetTester tester, Durum d, Widget sayfa, double yazi,
      [String ad = '']) async {
    await tester.pumpWidget(Kapsam(
      key: ValueKey('$ad$yazi'),
      durum: d,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: tema(),
        home: sayfa,
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c)
              .copyWith(textScaler: TextScaler.linear(yazi)),
          child: SayacliEkran(child: child!),
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  for (var k = 0; k < 3; k++) {
    testWidgets('sayfalar telefona sığar: ${kademeler[k]}', (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final sorunlar = <String>[];
      for (final s in sayfalar.entries) {
        final d = await hazirla(k);
        // Küçük telefonda ve büyütülmüş yazıyla yalnızca taşma aranır.
        for (final (en, yazi) in [(375.0, 1.0), (320.0, 1.3)]) {
          tester.view.physicalSize = Size(en, en == 375 ? 812 : 600);
          await ac(tester, d, s.value, yazi, s.key);
          final h = tester.takeException();
          if (h != null) {
            sorunlar.add('${s.key} ($en): ${'$h'.split('\n').take(3).join(' ')}');
          }
          if (en == 375 && k == 1) {
            await resim(tester, s.key);
            final kaydirilan = find.byType(Scrollable);
            if (kaydirilan.evaluate().isNotEmpty) {
              final p = tester
                  .state<ScrollableState>(kaydirilan.first)
                  .position;
              if (p.hasContentDimensions && p.maxScrollExtent > 80) {
                p.jumpTo(p.maxScrollExtent.clamp(0.0, 640.0));
                await tester.pumpAndSettle();
                await resim(tester, '${s.key}-b');
              }
            }
          }
        }
        await tester.pumpWidget(const SizedBox());
      }
      File('${klasor.path}/sorunlar-$k.txt')
          .writeAsStringSync(sorunlar.join('\n'));
      expect(sorunlar, isEmpty, reason: sorunlar.join('\n'));
    });
  }

  testWidgets('canlı kâşifin resimleri', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(640, 840);
    addTearDown(tester.view.reset);
    kasifHareketli = true;
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Wrap(children: [
        for (final s in const [
          [2, 0, 1, 0],
          [0, 5, 2, 1],
          [4, 4, 3, 2],
          [1, 1, 0, 3],
          [5, 3, 4, 4],
          [3, 2, 2, 0],
        ])
          SizedBox(
              width: 320, child: KasifSahnesi(s, kiz: s[0].isEven)),
      ]),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 2700));
    await resim(tester, '61-kasif-el');
    await tester.pump(const Duration(milliseconds: 1240));
    await resim(tester, '62-kasif-goz');
    await tester.tap(find.byType(KasifSahnesi).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await resim(tester, '63-kasif-zip');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('kâşifin parçaları hazır resimden çizilir', (tester) async {
    const s = [4, 5, 2, 2];
    final atlas = KasifAtlas.al(s, true, 2.5);
    expect(atlas, isNotNull);
    expect(atlas!.resim.height, lessThan(2048));
    expect(KasifAtlas.al(s, true, 2.5), same(atlas));
  });

  testWidgets('soldaki menünün resmi', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.reset);
    await ac(tester, await hazirla(1), const Kabuk(), 1);
    await tester.tap(find.text('Menü'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await resim(tester, '00-menu');
  });
}
