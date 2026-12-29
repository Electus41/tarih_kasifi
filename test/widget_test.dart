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
    await tester.tap(find.text(adim));
    await tester.pumpAndSettle();
  }
}

void main() {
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
    final soru = sorular.firstWhere((s) => find.text(s.soru).evaluate().isNotEmpty);
    await tester.tap(find.widgetWithText(Secenek, soru.dogru));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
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
    await tester.tap(find.text('İlkokul'));
    await tester.pump();
    await tester.tap(find.text('Başla'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Elif'), findsOneWidget);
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
    expect(find.text('6 / 6 doğru. Sıradaki durak açıldı!'), findsOneWidget);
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
    await tester.pump(const Duration(seconds: yildirimSuresi + 1));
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
    expect(find.text('10 / 10 doğru. Haftayı tamamladın!'), findsOneWidget);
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
}
