import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarih_kasifi/main.dart';
import 'package:tarih_kasifi/oyunlar.dart';
import 'package:tarih_kasifi/veri.dart';
import 'package:tarih_kasifi/wiki.dart';

Future<void> ac(WidgetTester tester, [String? modul]) async {
  SharedPreferences.setMockInitialValues({});
  vikiGetir = (ay, gun) async => [(yil: 1915, metin: 'Deneme $gun.$ay')];
  tester.view.physicalSize = const Size(600, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const TarihApp());
  await tester.pumpAndSettle();
  if (modul != null) {
    await tester.tap(find.text(modul));
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('kademe seçimi önerileri değiştirir', (tester) async {
    await ac(tester);
    await tester.tap(find.text('İlkokul'));
    await tester.pumpAndSettle();
    expect(find.text('İlkokul için önerilenler'), findsOneWidget);
  });

  testWidgets('fetih araması olayı bulur', (tester) async {
    await ac(tester, 'Kelime Ara');
    await tester.enterText(find.byType(TextField), 'fetih');
    await tester.pump();
    expect(find.text('İstanbul’un Fethi'), findsOneWidget);
  });

  testWidgets('doğru cevap 10 puan verir', (tester) async {
    await ac(tester, 'Yıl Bulmacası');
    await tester.tap(find.text('${olaylar.first.yil}'));
    await tester.pump();
    expect(find.text('10'), findsOneWidget);
  });

  testWidgets('müze ile göre süzülür', (tester) async {
    await ac(tester, 'İllere Göre Müzeler');
    await tester.enterText(find.byType(TextField), 'çanak');
    await tester.pump();
    expect(find.text('Troya Müzesi'), findsOneWidget);
    expect(find.text('Mevlana Müzesi'), findsNothing);
  });

  testWidgets('sıralama oyunu 20 puan verir', (tester) async {
    await ac(tester, 'Zaman Sıralama');
    for (final s in siralanacak) {
      await tester.tap(find.text(s));
      await tester.pump();
    }
    expect(find.text('20'), findsOneWidget);
  });

  testWidgets('eşleştirme oyunu 20 puan verir', (tester) async {
    await ac(tester, 'Eşleştirme');
    for (final e in eslesmeler.entries) {
      await tester.tap(find.text(e.key));
      await tester.pump();
      await tester.tap(find.text(e.value));
      await tester.pump();
    }
    expect(find.text('20'), findsOneWidget);
  });

  testWidgets('yazılan tarih internetten getirilir', (tester) async {
    await ac(tester);
    await tester.enterText(
        find.byKey(const Key('tarihKutusu')), '18 Mart 1915');
    await tester.tap(find.byTooltip('Tarihi getir'));
    await tester.pumpAndSettle();
    expect(find.text('Deneme 18.3'), findsOneWidget);
  });

  test('tarih yazımı çözülür', () {
    expect(tarihCoz('15.03'), (gun: 15, ay: 3, yil: null));
    expect(tarihCoz('29/5/1453'), (gun: 29, ay: 5, yil: 1453));
    expect(tarihCoz('31.02'), isNull);
  });
}
