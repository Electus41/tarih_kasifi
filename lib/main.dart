import 'dart:async';
import 'package:flutter/material.dart';
import 'ebeveyn.dart';
import 'durum.dart';
import 'efekt_yerel.dart' if (dart.library.js_interop) 'efekt_web.dart';
import 'ana.dart';
import 'sayfalar.dart';
import 'muzeler.dart';
import 'kasif.dart';
import 'tekrar.dart';
import 'veri.dart';
import 'okul.dart';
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

/// Altta duran bölüm sayısı; bunlar menüde yinelenmez.
const altSayisi = 4;

typedef Sekme = (String, IconData, IconData, Widget);

class _KabukState extends State<Kabuk> {
  final iskelet = GlobalKey<ScaffoldState>();
  String sekme = 'Ana Sayfa';

  @override
  Widget build(BuildContext context) {
    final sekmeler = <Sekme>[
      ('Ana Sayfa', Icons.home_outlined, Icons.home, const AnaEkran()),
      (
        'Keşfet',
        Icons.explore_outlined,
        Icons.explore,
        const KesfetEkrani()
      ),
      ('Oyunlar', Icons.extension_outlined, Icons.extension, const OyunEkrani()),
      // Ebeveyn bu bölümü kapatabilir.
      if (!Kapsam.of(context).okulGizli)
        ('Okul', Icons.school_outlined, Icons.school, const OkulEkrani()),
      (
        'Müzeler',
        Icons.account_balance_outlined,
        Icons.account_balance,
        const MuzeEkrani()
      ),
      ('Profil', Icons.person_outline, Icons.person, const ProfilEkrani()),
    ];
    final bulunan = sekmeler.indexWhere((s) => s.$1 == sekme);
    final no = bulunan < 0 ? 0 : bulunan;
    // Altta ilk dört bölüm durur; kalanlar soldan açılan menüdedir.
    final alttakiler = sekmeler.take(altSayisi).toList();
    return Scaffold(
      key: iskelet,
      drawer: _Menu(
          sekmeler: sekmeler,
          secili: no,
          sec: (ad) => setState(() => sekme = ad)),
      body: sekmeler[no].$4,
      bottomNavigationBar: NavigationBar(
        selectedIndex: no < alttakiler.length ? no + 1 : 0,
        onDestinationSelected: (i) => i == 0
            ? iskelet.currentState!.openDrawer()
            : setState(() => sekme = alttakiler[i - 1].$1),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.menu), label: 'Menü'),
          for (final (ad, bos, dolu, _) in alttakiler)
            NavigationDestination(
                icon: Icon(bos), selectedIcon: Icon(dolu), label: ad),
        ],
      ),
    );
  }
}

/// Soldan açılan menü: altta olmayan bölümler ve kısayollar.
class _Menu extends StatelessWidget {
  const _Menu(
      {required this.sekmeler, required this.secili, required this.sec});
  final List<Sekme> sekmeler;
  final int secili;
  final void Function(String ad) sec;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    Widget satir(IconData ikon, String ad, VoidCallback ac,
            {bool acik = false, String? son}) =>
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          child: ListTile(
            leading: Icon(ikon, color: acik ? kBakir : kMurekkep),
            title: Text(ad,
                style: const TextStyle(
                    color: kMurekkep, fontWeight: FontWeight.w700)),
            trailing: son == null ? null : Text(son),
            selected: acik,
            selectedTileColor: kAltin.withValues(alpha: 0.25),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            onTap: () {
              Navigator.pop(context);
              ac();
            },
          ),
        );
    return Drawer(
      backgroundColor: kKagit,
      child: SafeArea(
        child: ListView(padding: EdgeInsets.zero, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
            child: Row(children: [
              KasifResmi(d.kasif, boyut: 60, kiz: d.kiz),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.aktif?.ad ?? '',
                          style: const TextStyle(
                              color: kMurekkep,
                              fontSize: 19,
                              fontWeight: FontWeight.w900)),
                      Text('${kademeler[d.kademe]} • ${d.puan} puan',
                          style: const TextStyle(color: kSoluk)),
                    ]),
              ),
            ]),
          ),
          for (var i = altSayisi; i < sekmeler.length; i++)
            satir(i == secili ? sekmeler[i].$3 : sekmeler[i].$2,
                sekmeler[i].$1, () => sec(sekmeler[i].$1),
                acik: i == secili),
          const Divider(indent: 20, endIndent: 20),
          if (!d.okulGizli)
            satir(Icons.replay_circle_filled, 'Yanlışlarım',
                () => git(context, const TekrarSayfasi()),
                son: d.tekrarZamani.isEmpty
                    ? null
                    : '${d.tekrarZamani.length}'),
          satir(Icons.face, 'Kâşifim',
              () => git(context, const KasifSayfasi())),
          satir(Icons.family_restroom, 'Ebeveyn bölümü',
              () => git(context, const EbeveynSayfasi())),
        ]),
      ),
    );
  }
}
