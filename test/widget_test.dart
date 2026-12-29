import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarih_kasifi/basarimlar.dart';
import 'package:tarih_kasifi/canli_oyunlar.dart';
import 'package:tarih_kasifi/durum.dart';
import 'package:tarih_kasifi/oyun_ortak.dart';
import 'package:tarih_kasifi/oyunlar.dart';
import 'package:tarih_kasifi/oyun_veri.dart';
import 'package:tarih_kasifi/yeni_oyunlar.dart';
import 'package:tarih_kasifi/main.dart';
import 'package:tarih_kasifi/gorev.dart';
import 'package:tarih_kasifi/efekt.dart';
import 'package:tarih_kasifi/haftalik.dart';
import 'package:tarih_kasifi/harita.dart';
import 'package:tarih_kasifi/karar.dart';
import 'package:tarih_kasifi/pasaport.dart';
import 'package:tarih_kasifi/serit.dart';
import 'package:tarih_kasifi/soru_veri.dart';
import 'package:tarih_kasifi/ozel_gun.dart';
import 'package:tarih_kasifi/ders_veri.dart';
import 'package:tarih_kasifi/kasif.dart';
import 'package:tarih_kasifi/okul.dart';
import 'package:tarih_kasifi/sahne_veri.dart';
import 'package:tarih_kasifi/yaris.dart';
import 'package:tarih_kasifi/kademe_veri.dart';
import 'package:tarih_kasifi/derin_veri.dart';
import 'package:tarih_kasifi/sayac.dart';
import 'package:tarih_kasifi/ana.dart';
import 'package:tarih_kasifi/hikaye_secim.dart';
import 'package:tarih_kasifi/kelime.dart';
import 'package:tarih_kasifi/zaman_makinesi.dart';
import 'package:tarih_kasifi/koleksiyon.dart';
import 'package:tarih_kasifi/ses.dart';
import 'package:tarih_kasifi/video.dart';
import 'package:tarih_kasifi/kissa.dart';
import 'package:tarih_kasifi/hikaye.dart';
import 'package:tarih_kasifi/kisiler.dart';
import 'package:tarih_kasifi/muze_servisi.dart';
import 'package:tarih_kasifi/veri.dart';
import 'package:tarih_kasifi/wiki.dart';

const hazirProfil = <String, Object>{
  'profiller': '[{"ad":"Deneme","kademe":1}]'
};

/// Müzeler ve Profil soldan açılan menüdedir.
Future<void> menuGerekirse(WidgetTester tester, String ad) async {
  if (!['Müzeler', 'Profil'].contains(ad)) return;
  await tester.tap(find.text('Menü'));
  await tester.pumpAndSettle();
}

Future<void> ac(WidgetTester tester,
    [List<String> yol = const [],
    Map<String, Object> kayit = hazirProfil]) async {
  SharedPreferences.setMockInitialValues(kayit);
  vikiGetir =
      (ay, gun, tur) async => [(yil: 1915, metin: '${tur.ad} $gun.$ay')];
  onayliGetir = () async => {};
  efektCal = (_) async {};
  tester.view.physicalSize = const Size(600, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const TarihApp());
  await tester.pumpAndSettle();
  for (final adim in yol) {
    await menuGerekirse(tester, adim);
    await tester.tap(find.text(adim));
    await tester.pumpAndSettle();
  }
}

/// Ekrandaki zaman çizgisi görevini doğru sırayla çözer.
Future<void> sirala(WidgetTester tester) async {
  final gelen = olaylar
      .where((o) => find.widgetWithText(Secenek, o.baslik).evaluate().isNotEmpty)
      .toList()
    ..sort((a, b) => a.yil.compareTo(b.yil));
  expect(gelen.length, 4);
  for (final o in gelen) {
    await tester.tap(find.widgetWithText(Secenek, o.baslik));
    await tester.pumpAndSettle();
  }
  await tester.tap(find.text('Devam et'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => kasifHareketli = false);

  testWidgets('ana sayfa sade: tek olay ve kaynak yazısı yok', (tester) async {
    await ac(tester);
    expect(find.text(yaklasanOlay(DateTime.now()).baslik), findsOneWidget);
    expect(find.textContaining('Vikipedi'), findsNothing);
  });

  testWidgets('yazılan tarih internetten getirilir', (tester) async {
    await ac(tester);
    await tester.enterText(
        find.byKey(const Key('tarihKutusu')), '18 Mart 1915');
    await tester.tap(find.byTooltip('Tarihi getir'));
    await tester.pumpAndSettle();
    expect(find.text('Olaylar 18.3'), findsOneWidget);
    expect(find.text('Çanakkale Deniz Zaferi'), findsOneWidget);
    await tester.tap(find.text('Doğanlar'));
    await tester.pumpAndSettle();
    expect(find.text('Doğanlar 18.3'), findsOneWidget);
    expect(find.textContaining('Vikipedi'), findsNothing);
  });

  testWidgets('keşfet araması olayı bulur', (tester) async {
    await ac(tester, ['Keşfet']);
    await tester.enterText(find.byKey(const Key('aramaKutusu')), 'fetih');
    await tester.pump();
    expect(find.text('İstanbul’un Fethi'), findsOneWidget);
  });

  testWidgets('il seçilince müzeleri getirilir', (tester) async {
    muzeGetir = (il) async => [(ad: '$il Deneme Müzesi', konum: '1,2')];
    await ac(tester, ['Müzeler']);
    await tester.enterText(find.byKey(const Key('ilKutusu')), 'kocaeli');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kocaeli'));
    await tester.pumpAndSettle();
    expect(find.text('Kocaeli Deneme Müzesi'), findsOneWidget);
    expect(find.text('Kocaeli Müzesi'), findsOneWidget);
    expect(find.text('2 müze • henüz doğrulanmadı'), findsOneWidget);
  });

  testWidgets('yarışmada doğru cevap 10 puan verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Bilgi Yarışması']);
    final soru = yarismaSorulari.first.map((s) => s.split('|')).firstWhere(
        (s) => find.text(s[1]).evaluate().isNotEmpty);
    await tester.tap(find.widgetWithText(Secenek, soru[2]));
    await tester.pumpAndSettle();
    expect(find.text(soru[6]), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await menuGerekirse(tester, 'Profil');
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.textContaining('10 puan •'), findsOneWidget);
  });

  testWidgets('eşleştirme oyunu tamamlanır', (tester) async {
    await ac(tester, ['Oyunlar', 'Eşleştirme']);
    final gelen = eslesmeler.entries
        .where((e) => find.text(e.key).evaluate().isNotEmpty)
        .toList();
    expect(gelen, hasLength(6));
    for (final e in gelen) {
      await tester.tap(find.text(e.key));
      await tester.pump();
      await tester.tap(find.text(e.value));
      await tester.pump();
    }
    expect(find.text('Hepsini buldun, +20 puan!'), findsOneWidget);
  });

  testWidgets('tüm bölümler açılır', (tester) async {
    for (final ad in [
      'Zaman Tüneli',
      'İz Bırakanlar',
      'Kıssalar',
      'Canlı Hikâyeler'
    ]) {
      await ac(tester, ['Keşfet', ad]);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
    for (final ad in ['Hangi Yıl?', 'Zaman Sıralama', 'Kelime Kur']) {
      await ac(tester, ['Oyunlar', ad]);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
  });

  test('süzgeç şiddet haberlerini ayıklar, tarihî olayları bırakır', () {
    expect(uygunMu('Hava saldırısında 230 kişi öldü.'), isFalse);
    expect(uygunMu('İNTİHAR eylemi düzenlendi.'), isFalse);
    expect(uygunMu('Fatih Sultan Mehmet İstanbul’u fethetti.'), isTrue);
    expect(uygunMu('Türkiye olimpiyatlara katıldı.'), isTrue);
  });

  test('müze yanıtı tekrarsız ve sıralı çözülür', () {
    final liste = muzeleriCoz({
      'elements': [
        {'lat': 1, 'lon': 2, 'tags': {'name': 'Saat Müzesi'}},
        {'center': {'lat': 3, 'lon': 4}, 'tags': {'name': 'Basın Müzesi'}},
        {'lat': 1, 'lon': 2, 'tags': {'name': 'Saat Müzesi'}},
        {'lat': 5, 'lon': 6, 'tags': <String, dynamic>{}},
      ]
    });
    expect(liste.map((m) => m.ad), ['Basın Müzesi', 'Saat Müzesi']);
    expect(liste.first.konum, '3,4');
    expect(iller.length, 81);
  });

  testWidgets('doğrulanmış il listesi kendi kayıtlarını gösterir',
      (tester) async {
    final veri = onayliCoz(File('assets/muzeler.json').readAsStringSync());
    await ac(tester);
    onayliGetir = () async => veri;
    await menuGerekirse(tester, 'Müzeler');
    await tester.tap(find.text('Müzeler'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('ilKutusu')), 'kocaeli');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kocaeli'));
    await tester.pumpAndSettle();
    expect(veri['Kocaeli']!.muzeler.length, 17);
    expect(find.text('17 müze • son kontrol 28.12.2026'), findsOneWidget);
    expect(find.text('SEKA Kağıt Müzesi'), findsOneWidget);
  });

  testWidgets('resmî listeli ilde diğer kayıtlar ayrı gösterilir',
      (tester) async {
    final veri = onayliCoz(File('assets/muzeler.json').readAsStringSync());
    await ac(tester);
    onayliGetir = () async => veri;
    muzeGetir = (il) async => [(ad: 'Deneme Evi', konum: '3,4')];
    await menuGerekirse(tester, 'Müzeler');
    await tester.tap(find.text('Müzeler'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('ilKutusu')), 'bartın');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bartın'));
    await tester.pumpAndSettle();
    expect(find.text('4 resmî kayıt • son kontrol 28.12.2026'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Deneme Evi'), 300,
        scrollable: find.byType(Scrollable).last);
    expect(find.text('Diğer kayıtlar (henüz doğrulanmadı)'), findsOneWidget);
  });

  test('veri dosyasındaki iller geçerli, tekrarlar tanınır', () {
    final veri = onayliCoz(File('assets/muzeler.json').readAsStringSync());
    expect(veri.keys.every(iller.contains), isTrue);
    expect(ayniMuze('Arkeoloji Müzesi', 'Adana Arkeoloji Müzesi', 'Adana'),
        isTrue);
    expect(ayniMuze('Atatürk Müzesi', 'Atatürk Evi Müzesi', 'Adana'), isFalse);
  });

  testWidgets('ilk açılışta profil oluşturulur', (tester) async {
    await ac(tester, const [], {});
    await tester.tap(find.text('Geç'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('adKutusu')), 'Elif');
    for (final x in ['Kız', 'İlkokul', 'Başla']) {
      await tester.ensureVisible(find.text(x));
      await tester.pump();
      await tester.tap(find.text(x));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    await menuGerekirse(tester, 'Profil');
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Elif'), findsOneWidget);
    await tester.tap(find.text('Kâşifim'));
    await tester.pumpAndSettle();
    final d = Kapsam.of(tester.element(find.byType(KasifSayfasi)));
    expect(d.kiz, isTrue);
    await tester.ensureVisible(find.text('Erkek'));
    await tester.pump();
    await tester.tap(find.text('Erkek'));
    await tester.pumpAndSettle();
    expect(d.kiz, isFalse);
    final yedek = Durum();
    expect(yedek.yedekYukle(d.yedekKodu()), isTrue);
    expect(yedek.aktif!.kiz, isFalse);
  });

  testWidgets('ebeveyn PIN belirler ve süre sınırı koyar', (tester) async {
    await ac(tester, ['Profil', 'Ebeveyn bölümü']);
    await tester.enterText(find.byKey(const Key('pinKutusu')), '1234');
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('pinKutusu')), '1234');
    await tester.pumpAndSettle();
    await tester.tap(find.text('30 dk'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining('ebeveyn bölümünden'), findsOneWidget);
  });

  testWidgets('süre dolunca kilitlenir, PIN ile açılır', (tester) async {
    await ac(tester, const [], {
      'profiller':
          '[{"ad":"Deneme","kademe":1,"sureGunu":${gunNo()},"saniye":900}]',
      'pin': '1234',
      'sinir': 15,
    });
    expect(find.text('Bugünlük bu kadar!'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('pinKutusu')), '1234');
    await tester.pumpAndSettle();
    expect(find.text('Bugünlük bu kadar!'), findsNothing);
  });

  testWidgets('yolculukta altı doğru üç yıldız verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Zaman Yolculuğu']);
    await tester.tap(find.byTooltip('Bölüm 1'));
    await tester.pumpAndSettle();
    expect(find.text(duraklar.first.$1), findsOneWidget);
    await tester.tap(find.text('Keşfe başla'));
    await tester.pumpAndSettle();
    final sualler = [
      for (final s in cagSorulari[0].take(6)) sualCoz(s, 1)
    ];
    for (var i = 0; i < 6; i++) {
      final s = sualler.firstWhere((s) => find.text(s.soru).evaluate().isNotEmpty);
      await tester.tap(find.widgetWithText(Secenek, s.dogru));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Devam et'));
      await tester.pumpAndSettle();
    }
    await sirala(tester);
    expect(find.text('6 / 6 doğru. Sıradaki durak açıldı!'), findsOneWidget);
    expect(find.textContaining('Hatıran: Kil tablet'), findsOneWidget);
    await tester.tap(find.text('Haritaya dön'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 36 yıldız topladın'), findsOneWidget);
  });

  testWidgets('yeni oyunlar açılır ve oynanır', (tester) async {
    await ac(tester, ['Oyunlar', 'Tarih Dedektifi']);
    await tester.tap(find.text('Bir ipucu daha (puan azalır)'));
    await tester.pump();
    expect(find.text('30 puan'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());

    await ac(tester, ['Oyunlar', 'Kronoloji Kartları']);
    await tester.tap(find.byKey(const Key('yer0')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('yer2')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());

    await ac(tester, ['Oyunlar', 'Düello']);
    expect(find.text('İlk doğru dokunan puanı alır'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('oyun içerikleri tutarlı', () {
    for (final c in cagSorulari) {
      expect(c.length, 18);
      for (final s in c) {
        expect(s.split('|').length, 5, reason: s);
        expect(s.split('|').sublist(1).toSet().length, 4, reason: s);
      }
    }
    for (final d in dosyalar) {
      expect(d.split('|').length, 6, reason: d);
    }
    const dizi = [(yil: 100, ad: 'a'), (yil: 200, ad: 'b')];
    expect(yerDogru(dizi, (yil: 150, ad: 'x'), 1), isTrue);
    expect(yerDogru(dizi, (yil: 150, ad: 'x'), 0), isFalse);
  });

  testWidgets('kişi aranır ve ayrıntılı anlatım açılır', (tester) async {
    anlatimGetir = (ad) async => ['$ad için uzun anlatım'];
    await ac(tester, ['Keşfet', 'İz Bırakanlar']);
    await tester.enterText(find.byKey(const Key('kisiKutusu')), 'cezeri');
    await tester.pump();
    await tester.tap(find.text('Cezeri'));
    await tester.pumpAndSettle();
    expect(find.text('Biliyor muydun?'), findsOneWidget);
    await tester.tap(find.text('Devamını oku'));
    await tester.pumpAndSettle();
    expect(find.text('Cezeri için uzun anlatım'), findsOneWidget);
  });

  test('kişi kayıtları tutarlı', () {
    expect(kisiler.length, greaterThanOrEqualTo(90));
    expect(kisiler.map((k) => k.ad).toSet().length, kisiler.length);
    for (final s in kisiSatirlari) {
      expect(s.split('|').length, 6, reason: s);
    }
    for (var i = 0; i < kategoriler.length; i++) {
      expect(kisiler.any((k) => k.kategori == i), isTrue);
    }
    expect(anlatimAyikla('kısa\n${'a' * 100}'), ['a' * 100]);
  });

  testWidgets('hikâye baştan sona izlenip sorular çözülür', (tester) async {
    await ac(tester, ['Keşfet', 'Canlı Hikâyeler', 'Yazının doğuşu']);
    final h = hikayeler.first;
    for (var i = 0; i < h.sahneler.length; i++) {
      if (tahminSahneleri.contains(i)) {
        final t = hikayeTahminleri[h.baslik]![tahminSahneleri.indexOf(i)];
        final cevap = find.text(t.split('|')[1]);
        await tester.ensureVisible(cevap);
        await tester.tap(cevap);
        await tester.pumpAndSettle();
      }
      final dugme = find.text(
          i == h.sahneler.length - 1 ? 'Sorulara geç' : 'Sonraki sahne');
      await tester.ensureVisible(dugme);
      await tester.tap(dugme);
      await tester.pumpAndSettle();
    }
    for (final s in h.sorular) {
      final dogru = find.text(s.split('|')[1]);
      await tester.ensureVisible(dogru);
      await tester.tap(dogru);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Devam'));
      await tester.tap(find.text('Devam'));
      await tester.pumpAndSettle();
    }
    expect(find.textContaining('3 / 3 doğru'), findsOneWidget);
  });

  test('hikâye kayıtları tutarlı', () {
    expect(hikayeler.map((h) => h.baslik).toSet().length, hikayeler.length);
    for (final h in hikayeler) {
      expect(h.sahneler.length, greaterThanOrEqualTo(6), reason: h.baslik);
      for (final s in h.sahneler) {
        expect(s.split('|').length, 4, reason: s);
      }
      for (final s in h.sorular) {
        expect(s.split('|').length, 5, reason: s);
      }
    }
  });

  testWidgets('kıssa temaya göre seçilip okunur', (tester) async {
    await ac(tester, ['Keşfet', 'Kıssalar']);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Dürüstlük'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Boş saksı'));
    await tester.pumpAndSettle();
    expect(find.text('Sen ne düşünüyorsun?'), findsOneWidget);
    final k = kissalar.firstWhere((k) => k.baslik == 'Boş saksı');
    await tester.tap(find.widgetWithText(Secenek, k.ders));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining('1 / ${kissalar.length} kıssa'), findsOneWidget);
  });

  test('olay ve kıssa kayıtları tutarlı', () {
    expect(olaylar.length, greaterThanOrEqualTo(70));
    expect(olaylar.map((o) => o.baslik).toSet().length, olaylar.length);
    for (final o in olaylar) {
      expect((o.gun == null) == (o.ay == null), isTrue, reason: o.baslik);
    }
    expect(kissalar.map((k) => k.baslik).toSet().length, kissalar.length);
    for (var i = 0; i < temalar.length; i++) {
      expect(kissalar.any((k) => k.tema == i), isTrue);
    }
  });

  testWidgets('günün sorusu cevaplanınca görev işaretlenir', (tester) async {
    await ac(tester);
    expect(find.text('Günün görevi: 0 / 3'), findsOneWidget);
    await tester.tap(find.text('Günün sorusunu cevapla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(gununSorusu(gunNo()).split('|')[1]));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Günün görevi: 1 / 3'), findsOneWidget);
  });

  testWidgets('dinle düğmesi metni okutur', (tester) async {
    final okunan = <String>[];
    seslendir = (m) async => okunan.add(m);
    await ac(tester, ['Keşfet', 'Kıssalar', 'Boş saksı', 'Dinle']);
    expect(okunan.single, contains('tohum'));
  });

  testWidgets('koleksiyonda açık kart sayısı puanla artar', (tester) async {
    await ac(tester, ['Profil', 'Kartlarım'], {
      'profiller': '[{"ad":"Deneme","kademe":1,"puan":80}]'
    });
    expect(find.textContaining('5 / ${kisiler.length} kart'), findsOneWidget);
    expect(find.text(kartSirasi.first.ad), findsOneWidget);
  });

  testWidgets('tanıtım bitince profil formu gelir', (tester) async {
    await ac(tester, const [], {});
    expect(find.text('MHK Yazılım'), findsOneWidget);
    for (final dugme in ['İleri', 'İleri', 'Hadi başlayalım']) {
      await tester.tap(find.text(dugme));
      await tester.pumpAndSettle();
    }
    expect(find.byKey(const Key('adKutusu')), findsOneWidget);
  });

  testWidgets('Fatih hikâyesinde sahne videosu gösterilir', (tester) async {
    videoKur = (yol, yedek) => Text(yol);
    await ac(tester, ['Keşfet', 'Canlı Hikâyeler', 'Fatih’in gemileri']);
    expect(find.text('assets/videolar/fatih-2.mp4'), findsOneWidget);
    expect(find.byType(Sahne), findsNothing);
    await tester.tap(find.text('Sonraki sahne'));
    await tester.pumpAndSettle();
    expect(find.text('assets/videolar/fatih-3.mp4'), findsOneWidget);
  });

  test('sahne videolarının dosyaları var', () {
    for (var i = 0; i < 7; i++) {
      final yol = videoYolu('Fatih’in gemileri', i);
      if (yol == null) continue;
      expect(File(yol).existsSync(), isTrue, reason: yol);
      expect(File(yol.replaceFirst('.mp4', '.jpg')).existsSync(), isTrue);
    }
  });

  test('tarih yazımı çözülür', () {
    expect(tarihCoz('15.03'), (gun: 15, ay: 3, yil: null));
    expect(tarihCoz('29/5/1453'), (gun: 29, ay: 5, yil: 1453));
    expect(tarihCoz('31.02'), isNull);
  });

  test('olaylar sıralı ve yaklaşan olay doğru', () {
    for (var i = 1; i < olaylar.length; i++) {
      expect(olaylar[i].yil >= olaylar[i - 1].yil, isTrue);
    }
    expect(yaklasanOlay(DateTime(2026, 12, 31)).gun, isNotNull);
    expect(yaklasanOlay(DateTime(2026, 10, 29)).baslik,
        'Cumhuriyet ilan edildi');
  });

  testWidgets('hafıza kartları eşleşince puan verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Hafıza Kartları']);
    final ciftler = <int>{
      for (var i = 0; i < hafizaCiftleri.length; i++)
        if (find.byKey(Key('kart-$i-0')).evaluate().isNotEmpty) i
    };
    expect(ciftler.length, 6);
    for (final i in ciftler) {
      await tester.tap(find.byKey(Key('kart-$i-0')));
      await tester.pump();
      await tester.tap(find.byKey(Key('kart-$i-1')));
      await tester.pumpAndSettle();
    }
    expect(find.textContaining('6 hamlede bitirdin! +30 puan'), findsOneWidget);
  });

  testWidgets('yıldırım turu süre bitince sonucu gösterir', (tester) async {
    await ac(tester, ['Oyunlar', 'Yıldırım Turu', 'Başla']);
    await tester.pump(Duration(seconds: yildirimSuresi(1) + 1));
    await tester.pumpAndSettle();
    expect(find.text('0 doğru • +0 puan'), findsOneWidget);
  });

  test('hafıza destesi ve başarımlar tutarlı', () {
    expect(hafizaDestesi(0).length, 8);
    expect(hafizaDestesi(2).length, 16);
    expect(hafizaYildizi(6, 6), 3);
    expect(hafizaYildizi(30, 6), 1);
    final d = Durum()..profilEkle('A', 1);
    expect(basarimlar(d).where((x) => x.simdi >= x.hedef), isEmpty);
    d.puanEkle(100);
    expect(basarimlar(d).where((x) => x.simdi >= x.hedef).length, 2);
  });

  test('tüm veriler silinince ilk açılışa döner', () async {
    SharedPreferences.setMockInitialValues(hazirProfil);
    final d = Durum();
    await d.yukle();
    expect(d.aktif, isNotNull);
    await d.herSeyiSil();
    expect(d.aktif, isNull);
    final yeni = Durum();
    await yeni.yukle();
    expect(yeni.aktif, isNull);
  });

  testWidgets('haritada yer seçilir ve yol izlenir', (tester) async {
    await ac(tester, ['Keşfet', 'Tarih Haritası']);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Malazgirt'));
    await tester.pumpAndSettle();
    expect(find.text('Malazgirt • 1071 Zaferi'), findsOneWidget);
    await tester.tap(find.text('Millî Mücadele yolu'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Durak 1 / 5'), findsOneWidget);
    await tester.tap(find.byTooltip('Sonraki durak'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Amasya Genelgesi.'), findsOneWidget);
  });

  testWidgets('kararlar tarihle aynıysa 80 puan verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Kararı Sen Ver', 'İstanbul kuşatması']);
    final adimlar = senaryolar.first.adimlar;
    for (var i = 0; i < adimlar.length; i++) {
      await tester.tap(find.text(adimlar[i].secenekler.first));
      await tester.pumpAndSettle();
      await tester
          .tap(find.text(i == adimlar.length - 1 ? 'Sonucu gör' : 'Devam et'));
      await tester.pumpAndSettle();
    }
    expect(find.text('8 / 8 kararın tarihle aynı'), findsOneWidget);
    expect(find.text('+80 puan'), findsOneWidget);
  });

  testWidgets('pasaporta damga basılır', (tester) async {
    await ac(tester, ['Müzeler', 'Müze Pasaportu', 'Adana', 'Damga bas']);
    expect(find.text('1 / 81 ilde damga'), findsOneWidget);
  });

  testWidgets('zaman şeridi açılır', (tester) async {
    await ac(tester, ['Keşfet', 'Zaman Şeridi']);
    await tester.tap(find.widgetWithText(ChoiceChip, caglar[2]));
    await tester.pumpAndSettle();
    expect(find.text('İstanbul’un Fethi'), findsOneWidget);
  });

  test('harita, senaryo ve şerit kayıtları tutarlı', () {
    final adlar = yerler.map((y) => y.ad).toSet();
    expect(adlar.length, yerler.length);
    for (final y in yollar) {
      expect(adlar.containsAll(y.duraklar.map((d) => d.$1)), isTrue,
          reason: y.ad);
    }
    for (final s in senaryolar) {
      expect(s.adimlar.length, 8);
      for (final a in s.adimlar) {
        expect(a.secenekler.toSet().length, 3);
      }
    }
    for (var i = 1; i < serit.length; i++) {
      expect(serit[i].yil, greaterThan(serit[i - 1].yil));
    }
  });

  test('pasaport bölgeleri 81 ili birer kez içerir', () {
    final hepsi = bolgeler.values.expand((b) => b).toList();
    expect(hepsi.length, 81);
    expect(hepsi.toSet(), iller.toSet());
  });

  testWidgets('keşfet araması haritadaki yeri açar', (tester) async {
    await ac(tester, ['Keşfet']);
    await tester.enterText(
        find.byKey(const Key('aramaKutusu')), 'göbeklitepe');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Göbeklitepe • Çok eski bir yapı'));
    await tester.pumpAndSettle();
    expect(find.text('Tarih Haritası'), findsOneWidget);
    expect(find.text('Göbeklitepe • Çok eski bir yapı'), findsOneWidget);
  });

  testWidgets('haftalık görevde 10 doğru 50 puan kazandırır', (tester) async {
    await ac(tester);
    await tester.tap(find.textContaining('Haftanın görevi'));
    await tester.pumpAndSettle();
    final sorular = cagSorulari[haftaKonusu(haftaNo())];
    for (var i = 0; i < 10; i++) {
      final satir = sorular
          .firstWhere((s) => find.text(s.split('|')[0]).evaluate().isNotEmpty);
      await tester.tap(find.text(satir.split('|')[1]));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Devam et'));
      await tester.pumpAndSettle();
    }
    expect(find.text('10 / 10 doğru. İlk aşama tamam!'), findsOneWidget);
    await tester.tap(find.text('İkinci aşamaya geç'));
    await tester.pumpAndSettle();
    await sirala(tester);
    for (final e in zamanEsyalari[haftaKonusu(haftaNo())]) {
      if (find.text(e).evaluate().isEmpty) continue;
      await tester.tap(find.text(e));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Devam et'));
    await tester.pumpAndSettle();
    expect(find.text('Haftayı tamamladın!'), findsOneWidget);
    expect(find.text('Toplam 1 hafta rozetin var.'), findsOneWidget);
  });

  testWidgets('aile tablosu açılır ve ses kapatılır', (tester) async {
    await ac(tester, ['Profil', 'Aile Tablosu']);
    expect(find.textContaining('puan'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
  });

  testWidgets('danışman bir yanlış seçeneği eler', (tester) async {
    await ac(tester, ['Oyunlar', 'Kararı Sen Ver', 'Toprak pazarlığı']);
    final a = senaryolar[3].adimlar.first;
    await tester.tap(find.text('Danışmana sor (3 hak)'));
    await tester.pumpAndSettle();
    expect(find.text(a.secenekler.first), findsOneWidget);
    expect(
        a.secenekler.skip(1).where((y) => find.text(y).evaluate().isNotEmpty),
        hasLength(1));
  });

  testWidgets('Zaman Makinesi doğru çağda puan verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Zaman Makinesi']);
    var cag = 0;
    for (var i = 0; i < zamanEsyalari.length; i++) {
      if (zamanEsyalari[i].any((e) => find.text(e).evaluate().isNotEmpty)) {
        cag = i;
      }
    }
    await tester.tap(find.text(caglar[cag]));
    await tester.pumpAndSettle();
    expect(find.text('Doğru zamana gitti!'), findsOneWidget);
  });

  testWidgets('Haritada Bul oyunu cevabı açıklar', (tester) async {
    await ac(tester, ['Keşfet', 'Tarih Haritası', 'Haritada Bul oyunu']);
    await tester.tap(find.widgetWithText(ActionChip, 'A'));
    await tester.pumpAndSettle();
    expect(find.text('Devam et'), findsOneWidget);
  });

  test('tahmin kayıtları ve eşya havuzu tutarlı', () {
    for (final h in hikayeler) {
      final t = hikayeTahminleri[h.baslik]!;
      expect(t.length, tahminSahneleri.length, reason: h.baslik);
      for (final s in t) {
        expect(s.split('|').length, 4, reason: s);
      }
    }
    final esyalar = zamanEsyalari.expand((e) => e).toList();
    expect(esyalar.toSet().length, esyalar.length);
    expect(zamanEsyalari.length, caglar.length);
  });

  testWidgets('Kelime Kur kelimeyi çözünce bilgi verir', (tester) async {
    await ac(tester, ['Oyunlar', 'Kelime Kur', 'Karışık']);
    final soz = sozcukler.first
        .firstWhere((x) => find.text('İpucu: ${x.$2}').evaluate().isNotEmpty);
    for (final harf in soz.$1.split('')) {
      final cip = find.byWidgetPredicate((w) =>
          w is ActionChip &&
          w.onPressed != null &&
          (w.label as Text).data == harf);
      await tester.tap(cip.first);
      await tester.pumpAndSettle();
    }
    expect(find.text('Doğru, +15 puan! (hız bonusu)'), findsOneWidget);
    expect(find.text('Biliyor muydun? ${soz.$3}'), findsOneWidget);
  });

  testWidgets('Kelime Kur harf açma jokeri azalır', (tester) async {
    await ac(tester, ['Oyunlar', 'Kelime Kur', 'Yapılar', 'Harf aç (3)']);
    expect(find.text('Harf aç (2)'), findsOneWidget);
  });

  test('kelime listeleri tutarlı', () {
    final hepsi = sozcukler.expand((l) => l).map((s) => s.$1).toList();
    expect(hepsi.toSet().length, hepsi.length);
    expect(sozcukler.length, seviyeler.length);
    for (final t in kelimeTemalari.entries.where((t) => t.value.isNotEmpty)) {
      expect(hepsi.toSet().containsAll(t.value), isTrue, reason: t.key);
      for (final l in sozcukler) {
        expect(l.where((s) => t.value.contains(s.$1)).length,
            greaterThanOrEqualTo(3),
            reason: t.key);
      }
    }
    for (final s in sifreler) {
      expect(s.$1.length, 9, reason: s.$1);
    }
  });

  const sinirli = <String, Object>{...hazirProfil, 'sinir': 15};

  testWidgets('süre sayacı bütün sayfalarda geri sayar', (tester) async {
    await ac(tester, [], sinirli);
    expect(find.textContaining('Kalan süre'), findsOneWidget);
    final d = Kapsam.of(tester.element(find.byType(AnaEkran)));
    final once = d.kalan.value!;
    await tester.pump(const Duration(seconds: 3));
    expect(d.kalan.value, once - 3);
    for (final adim in ['Keşfet', 'Oyunlar', 'Bilgi Yarışması']) {
      await tester.tap(find.text(adim));
      await tester.pumpAndSettle();
      expect(find.textContaining('Kalan süre'), findsOneWidget, reason: adim);
    }
  });

  testWidgets('sayaç sıfırlanınca kilitlenir, sınır yoksa görünmez',
      (tester) async {
    await ac(tester);
    expect(find.textContaining('Kalan süre'), findsNothing);
    final d = Kapsam.of(tester.element(find.byType(AnaEkran)));
    d.sinirSec(15);
    await tester.pump();
    expect(find.textContaining('Kalan süre'), findsOneWidget);
    while (d.kalan.value! > 0) {
      d.tik();
    }
    await tester.pumpAndSettle();
    expect(find.text('Bugünlük bu kadar!'), findsOneWidget);
  });

  testWidgets('Hakkında penceresinde lisans listesi yok', (tester) async {
    await ac(tester, ['Profil', 'Hakkında']);
    expect(find.text('Sürüm 0.4'), findsOneWidget);
    expect(find.byType(AboutDialog), findsNothing);
    await tester.tap(find.text('Kapat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gizlilik'));
    await tester.pumpAndSettle();
    expect(find.text('Açık kaynak lisansları'), findsOneWidget);
  });

  test('süre yazımı', () {
    expect(sureYaz(75), '01:15');
    expect(sureYaz(3900), '1:05:00');
  });

  testWidgets('yarışmada jokerler ve canlar çalışır', (tester) async {
    await ac(tester, ['Oyunlar', 'Bilgi Yarışması']);
    expect(find.byType(Secenek), findsNWidgets(4));
    await tester.tap(find.text('Yarı yarıya (2)'));
    await tester.pumpAndSettle();
    expect(find.byType(Secenek), findsNWidgets(2));
    await tester.tap(find.text('Soruyu değiştir (1)'));
    await tester.pumpAndSettle();
    expect(find.byType(Secenek), findsNWidgets(4));
    for (var i = 0; i < 3; i++) {
      final s = yarismaSorulari.first.map((s) => s.split('|')).firstWhere(
          (s) => find.text(s[1]).evaluate().isNotEmpty);
      await tester.tap(find.widgetWithText(Secenek, s[3]));
      await tester.pumpAndSettle();
      await tester.tap(find.text(i == 2 ? 'Sonucu gör' : 'Devam et'));
      await tester.pumpAndSettle();
    }
    expect(find.text('0 / 12 doğru • 0 puan'), findsOneWidget);
  });

  test('yarışma soruları ve duraklar tutarlı', () {
    expect(yarismaSorulari.length, yarismaSeviyeleri.length);
    expect(duraklar.length, 12);
    final gorulen = <String>{};
    for (final l in yarismaSorulari) {
      expect(l.length, greaterThanOrEqualTo(20));
      for (final s in l) {
        final p = s.split('|');
        expect(p.length, 7, reason: s);
        expect(int.parse(p[0]), inInclusiveRange(0, 3), reason: s);
        expect(p.sublist(2, 6).toSet().length, 4, reason: s);
        expect(gorulen.add(p[1]), isTrue, reason: s);
      }
    }
  });

  Map<String, Object> profil(int kademe) =>
      {'profiller': '[{"ad":"Deneme","kademe":$kademe}]'};

  test('her kademenin kendi soruları var', () {
    final gorulen = <String>{};
    for (var k = 0; k < kademeler.length; k++) {
      final havuz = cagHavuzu(k);
      expect(havuz.length, caglar.length);
      for (final c in havuz) {
        expect(c.length, 18);
        for (final s in c) {
          expect(s.split('|').toSet().length, 5, reason: s);
          if (k != 1) expect(gorulen.add(s.split('|')[0]), isTrue, reason: s);
        }
      }
      expect(siralamaSec(k).length, 3 + k);
      for (final e in esyaHavuzu(k)) {
        expect(e.toSet().length, e.length);
        expect(e.length, greaterThanOrEqualTo(6));
      }
    }
    final adlar = olaylar.map((o) => o.baslik).toSet();
    expect(adlar.containsAll(kolayOlaylar), isTrue);
    expect(olayDerin.keys.toSet(), adlar);
    expect(hikayeDerin.keys.toSet(), hikayeler.map((h) => h.baslik).toSet());
  });

  for (var k = 0; k < 3; k += 2) {
    testWidgets('oyunlar ${kademeler[k]} düzeyinde açılır', (tester) async {
      await ac(tester, ['Oyunlar'], profil(k));
      expect(find.textContaining('${kademeler[k]} düzeyine'), findsOneWidget);
      for (final ad in [
        'Zaman Makinesi',
        'Tarih Dedektifi',
        'Kronoloji Kartları',
        'Düello',
        'Bilgi Yarışması',
        'Hangi Yıl?',
        'Zaman Sıralama',
        'Eşleştirme',
        'Hafıza Kartları',
      ]) {
        await tester.tap(find.text(ad));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: ad);
        if (ad == 'Düello') {
          await tester.tap(find.byTooltip('Çık'));
        } else {
          await tester.pageBack();
        }
        await tester.pumpAndSettle();
      }
      for (final tema in kelimeTemalari.keys) {
        await tester.tap(find.text('Kelime Kur'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(tema));
        await tester.pumpAndSettle();
        expect(find.textContaining('1 / 9'), findsOneWidget, reason: tema);
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    });
  }

  testWidgets('kararda ilkokula iki seçenek gelir', (tester) async {
    await ac(tester, ['Oyunlar', 'Kararı Sen Ver', 'Toprak pazarlığı'],
        profil(0));
    expect(find.byType(Secenek), findsNWidgets(2));
    expect(find.textContaining('1 / 5'), findsOneWidget);
  });

  testWidgets('lisede olay derinlemesine anlatılır', (tester) async {
    await ac(tester, [], profil(2));
    final olay = yaklasanOlay(DateTime.now());
    await tester.tap(find.text(olay.baslik));
    await tester.pumpAndSettle();
    expect(find.text(olayDerin[olay.baslik]!), findsOneWidget);
  });

  testWidgets('yanlış cevap deftere girer ve tekrar sorulur', (tester) async {
    await ac(tester, ['Oyunlar', 'Bilgi Yarışması']);
    final d = Kapsam.of(tester.element(find.byType(Secenek).first));
    final s = yarismaSorulari.first.map((s) => s.split('|')).firstWhere(
        (s) => find.text(s[1]).evaluate().isNotEmpty);
    await tester.tap(find.widgetWithText(Secenek, s[3]));
    await tester.pumpAndSettle();
    expect(d.tekrarZamani.length, 1);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ana Sayfa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yanlışlarım'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tekrara başla (1 soru)'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(Secenek, s[2]));
    await tester.pumpAndSettle();
    expect(d.tekrarZamani, isEmpty);
    expect(d.yanlisSayisi, 1);
  });

  test('tekrar üçüncü doğruda biter, kayıt geri okunur', () async {
    SharedPreferences.setMockInitialValues(hazirProfil);
    final d = Durum();
    await d.yukle();
    const satir = 'Soru?|a|b|c|d';
    d.cevapKaydet(satir, false, cag: 2);
    for (var i = 0; i < 3; i++) {
      expect(d.yanlisSayisi, 1);
      d.tekrarSonucu(satir, true);
    }
    expect(d.yanlisSayisi, 0);
    d.cevapKaydet(satir, false, cag: 2);
    d.kasifSec(0, 2);
    final e = Durum();
    await e.yukle();
    expect(e.yanlisSayisi, 1);
    expect(e.aktif!.cagToplam[2], 2);
    expect(e.kasif[0], 2);
  });

  testWidgets('ebeveyn raporu ve okul düğmesi', (tester) async {
    await ac(tester, ['Profil', 'Ebeveyn bölümü'], {
      'profiller': '[{"ad":"Deneme","kademe":1,"cagDogru":[1,9,0,0],'
          '"cagToplam":[10,10,0,0],"gunler":{"${gunNo()}":600}}]',
      'pin': '1234',
    });
    await tester.enterText(find.byKey(const Key('pinKutusu')), '1234');
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Raporu gör'));
    await tester.pumpAndSettle();
    expect(find.textContaining('10 dakika'), findsOneWidget);
    expect(find.textContaining('İlk Çağ. '), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Okul'), findsNothing);
    expect(find.text('Ebeveyn bölümü'), findsOneWidget);
  });

  testWidgets('kâşif parçaları puanla açılır', (tester) async {
    await ac(tester, ['Profil', 'Kâşifim'], {
      'profiller': '[{"ad":"Deneme","kademe":1,"puan":60}]'
    });
    await tester.tap(find.text('Kâşif şapkası'));
    await tester.pumpAndSettle();
    final d = Kapsam.of(tester.element(find.byType(KasifSayfasi)));
    expect(d.kasif[0], 2);
    expect(find.text('Fes • 150'), findsOneWidget);
  });

  testWidgets('canlı kâşif oynar, dokununca zıplar', (tester) async {
    kasifHareketli = true;
    for (var i = 0; i < 6; i++) {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
            child: KasifSahnesi([
          for (final b in kasifParcalari) i < b.length ? i : b.length - 1
        ])),
      ));
      await tester.tap(find.byType(KasifSahnesi));
      for (var j = 0; j < 8; j++) {
        await tester.pump(const Duration(milliseconds: 730));
      }
      expect(tester.takeException(), isNull);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('kâşif resmi bütün parçalarla çizilir', (tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pumpWidget(Center(
          child: KasifResmi([
        for (final b in kasifParcalari) i < b.length ? i : b.length - 1
      ], kiz: i.isEven)));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('çağ finali taç kazandırır', (tester) async {
    await ac(tester, ['Oyunlar', 'Zaman Yolculuğu'], {
      'profiller':
          '[{"ad":"Deneme","kademe":1,"yildizlar":{"0":3,"1":3,"2":3}}]'
    });
    await tester.tap(find.text('İlk Çağ Finali'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finale başla'));
    await tester.pumpAndSettle();
    await sirala(tester);
    for (final e in zamanEsyalari[0]) {
      if (find.text(e).evaluate().isEmpty) continue;
      await tester.tap(find.text(e));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Devam et'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 8; i++) {
      final s = cagSorulari[0].map((s) => s.split('|')).firstWhere(
          (s) => find.text(s[0]).evaluate().isNotEmpty);
      await tester.tap(find.widgetWithText(Secenek, s[1]));
      await tester.pumpAndSettle();
      await tester.tap(find.text(i == 7 ? 'Sonucu gör' : 'Devam et'));
      await tester.pumpAndSettle();
    }
    expect(find.text('İlk Çağ tacını kazandın!'), findsOneWidget);
  });

  testWidgets('okul köşesinde ünite ve prova çözülür', (tester) async {
    await ac(tester, ['Okul', '8. sınıf']);
    expect(find.text('Bir Kahraman Doğuyor'), findsOneWidget);
    await tester.tap(find.text('Bir Kahraman Doğuyor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Soruları çöz'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Secenek).first);
    await tester.pumpAndSettle();
    expect(find.text('Devam et'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('LGS provası'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 10; i++) {
      await tester.tap(find.byType(Secenek).first);
      await tester.pumpAndSettle();
    }
    expect(find.textContaining('/ 10 doğru'), findsOneWidget);
  });

  testWidgets('yarış kodu aynı soruları verir', (tester) async {
    expect(yarisCoz('991234'), isNull);
    expect(yarisCoz(yarisKodu(2, 1, 42)),
        (kademe: 2, cag: 1, tohum: 320042));
    final y = yarisCoz('201234')!;
    expect(yarisSorulari(y), yarisSorulari(y));
    expect(yarisSorulari(y).length, 10);
    await ac(tester, ['Okul', 'Sınıf Yarışı']);
    await tester.enterText(find.byKey(const Key('yarisKutusu')), '201234');
    await tester.tap(find.text('Başla'));
    await tester.pumpAndSettle();
    expect(find.text(yarisSorulari(y).first.satir.split('|').first),
        findsOneWidget);
  });

  test('yeni içerik kayıtları tutarlı', () {
    for (final h in hikayeler) {
      expect(kisaSahneler[h.baslik]!.length, h.sahneler.length,
          reason: h.baslik);
      expect(liseNotlari.containsKey(h.baslik), isTrue);
    }
    expect(kisiDerin.keys.toSet(), kisiler.map((k) => k.ad).toSet());
    for (final d in [...kolayDosyalar, ...zorDosyalar]) {
      expect(d.split('|').length, 6, reason: d);
    }
    for (final tur in ['kişi', 'eser', 'olay']) {
      expect(kolayDosyalar.where((d) => d.startsWith(tur)).length,
          greaterThanOrEqualTo(3));
    }
    for (final s in kademeSiniflari.expand((s) => s)) {
      final u = uniteler.where((u) => u.sinif == s);
      expect(u.expand((u) => u.sorular).length,
          greaterThanOrEqualTo(provaBilgisi(s).$2));
      for (final q in u.expand((u) => u.sorular)) {
        expect(q.split('|').length, 6, reason: q);
      }
    }
  });

  testWidgets('oyunda bilinemeyen soru Okul’daki üniteye götürür',
      (tester) async {
    await ac(tester, ['Oyunlar', 'Zaman Yolculuğu']);
    await tester.tap(find.byTooltip('Bölüm 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keşfe başla'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      final s = cagSorulari[0].map((s) => s.split('|')).firstWhere(
          (s) => find.text(s[0]).evaluate().isNotEmpty);
      await tester.tap(find.widgetWithText(Secenek, s[2]));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Devam et'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Bilemediklerini Okul’da çalış (6)'));
    await tester.pumpAndSettle();
    expect(find.text('5. sınıf • 6 yanlışın bu konudan'), findsOneWidget);
    await tester.tap(find.text('Ortak Mirasımız'));
    await tester.pumpAndSettle();
    expect(find.text('Kısa özet'), findsOneWidget);
  });

  test('her çağın ortaokul ve lisede ünitesi var', () {
    for (var c = 0; c < caglar.length; c++) {
      expect(cagUniteleri(c, 1), isNotEmpty);
      expect(cagUniteleri(c, 2), isNotEmpty);
    }
  });

  testWidgets('soldaki menü bölümleri ve kısayolları açar', (tester) async {
    await ac(tester, ['Menü']);
    expect(find.byType(Drawer), findsOneWidget);
    // Alttaki bölümler menüde yinelenmez.
    expect(find.text('Keşfet'), findsOneWidget);
    await tester.tap(find.text('Kâşifim'));
    await tester.pumpAndSettle();
    expect(find.byType(KasifSayfasi), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsNothing);
    await menuGerekirse(tester, 'Müzeler');
    await tester.tap(find.text('Müzeler'));
    await tester.pumpAndSettle();
    expect(find.text('Müze Pasaportu'), findsOneWidget);
  });

  test('yedek başka cihazda aynı kayıtları açar', () async {
    SharedPreferences.setMockInitialValues({
      'profiller': '[{"ad":"Çağrı","kademe":2,"puan":340}]',
      'pin': '4321',
    });
    final a = Durum();
    await a.yukle();
    final kod = a.yedekKodu();
    expect(yedekAdlari(kod), ['Çağrı']);
    expect(utf8.decode(base64Decode(kod.substring(4))), isNot(contains('4321')));
    SharedPreferences.setMockInitialValues(hazirProfil);
    final b = Durum();
    await b.yukle();
    expect(b.yedekYukle('bozuk'), isFalse);
    expect(b.yedekYukle('TK1:${base64Encode(utf8.encode('{}'))}'), isFalse);
    expect(b.aktif!.ad, 'Deneme');
    expect(b.yedekYukle('  $kod\n'), isTrue);
    expect(b.puan, 340);
    expect(b.kademe, 2);
  });

  test('özel günler takvime uyar', () {
    expect(ozelGun(DateTime(2027, 4, 23))!.ad, contains('Çocuk'));
    expect(ozelGun(DateTime(2027, 4, 24)), isNull);
    expect(kalanGun(ozelGunler.first, DateTime(2027, 3, 11)), 1);
    expect(kalanGun(ozelGunler.first, DateTime(2026, 12, 30)), 72);
    for (final g in ozelGunler) {
      expect(g.sorular.length, 3);
      for (final s in g.sorular) {
        expect(s.split('|').length, 6, reason: s);
      }
    }
  });
}
