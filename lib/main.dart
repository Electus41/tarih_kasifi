import 'dart:async';
import 'package:flutter/material.dart';
import 'ebeveyn.dart';
import 'durum.dart';
import 'efekt_yerel.dart' if (dart.library.js_interop) 'efekt_web.dart';
import 'ana.dart';
import 'sayfalar.dart';
import 'muzeler.dart';
import 'oyunlar.dart';
import 'profil.dart';
import 'sayac.dart';
import 'tanitim.dart';
import 'ortak.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  efektHazirla();
  runApp(const TarihApp());
}

class TarihApp extends StatefulWidget {
  const TarihApp({super.key});

  @override
  State<TarihApp> createState() => _TarihAppState();
}

class _TarihAppState extends State<TarihApp> {
  final durum = Durum();
  Timer? sayac;

  @override
  void initState() {
    super.initState();
    durum.yukle();
    // Uygulama ekrandayken geçen süre sayılır.
    sayac = Timer.periodic(const Duration(seconds: 1), (_) {
      final hal = WidgetsBinding.instance.lifecycleState;
      if (hal == null || hal == AppLifecycleState.resumed) durum.tik();
    });
  }

  @override
  void dispose() {
    sayac?.cancel();
    durum.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Kapsam(
        durum: durum,
        child: MaterialApp(
          title: 'Tarih Kâşifi',
          debugShowCheckedModeBanner: false,
          theme: tema(),
          home: const Giris(),
          // Süre kilidi açık olan her sayfanın üstüne gelir.
          builder: (context, child) => Stack(children: [
            Positioned.fill(child: SayacliEkran(child: child!)),
            if (Kapsam.of(context).sureDoldu)
              Positioned.fill(
                child: Overlay(initialEntries: [
                  OverlayEntry(builder: (_) => const SureKilidi()),
                ]),
              ),
          ]),
        ),
      );
}

/// Profil yoksa karşılama, varsa uygulama.
class Giris extends StatelessWidget {
  const Giris({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    if (!d.hazir) return const Scaffold(body: Center(child: Logo(boyut: 96)));
    if (d.aktif != null) return const Kabuk();
    return d.tanitildi ? const Karsilama() : const Tanitim();
  }
}

class Kabuk extends StatefulWidget {
  const Kabuk({super.key});

  @override
  State<Kabuk> createState() => _KabukState();
}

class _KabukState extends State<Kabuk> {
  int sekme = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: [
          const AnaEkran(),
          const KesfetEkrani(),
          const OyunEkrani(),
          const MuzeEkrani(),
          const ProfilEkrani(),
        ][sekme],
        bottomNavigationBar: NavigationBar(
          selectedIndex: sekme,
          onDestinationSelected: (i) => setState(() => sekme = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Ana Sayfa'),
            NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore),
                label: 'Keşfet'),
            NavigationDestination(
                icon: Icon(Icons.extension_outlined),
                selectedIcon: Icon(Icons.extension),
                label: 'Oyunlar'),
            NavigationDestination(
                icon: Icon(Icons.account_balance_outlined),
                selectedIcon: Icon(Icons.account_balance),
                label: 'Müzeler'),
            NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profil'),
          ],
        ),
      );
}
