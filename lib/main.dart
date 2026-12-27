import 'package:flutter/material.dart';
import 'ortak.dart';
import 'oyunlar.dart';
import 'sayfalar.dart';
import 'veri.dart';
import 'wiki.dart';

void main() => runApp(const TarihApp());

class TarihApp extends StatelessWidget {
  const TarihApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Tarih Kâşifi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: kVurgu, brightness: Brightness.dark),
          scaffoldBackgroundColor: kZemin,
          appBarTheme: const AppBarTheme(backgroundColor: kBar, elevation: 0),
          useMaterial3: true,
        ),
        home: const AnaSayfa(),
      );
}

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class Modul {
  const Modul(this.ad, this.alt, this.ikon, this.renk, this.sayfa);
  final String ad, alt;
  final IconData ikon;
  final Color renk;
  final Widget Function(Durum) sayfa;
}

final moduller = [
  Modul('Tarihteki Olaylar', 'Zaman sırasıyla tüm olaylar', Icons.timeline,
      kVurgu, (d) => OlaylarSayfasi(durum: d)),
  Modul('Yıl Bulmacası', 'Olayların yılını bil', Icons.extension,
      const Color(0xFFE58A6B), (d) => BulmacaSayfasi(durum: d)),
  Modul('Eşleştirme', 'Kişiyi eseriyle buluştur', Icons.join_inner,
      const Color(0xFF9FBF8F), (d) => EslestirmeOyunu(durum: d)),
  Modul('Zaman Sıralama', 'Olayları eskiden yeniye diz', Icons.swap_vert,
      const Color(0xFF8FB7C9), (d) => SiralamaOyunu(durum: d)),
  Modul('Kelime Bulmaca', 'Harflerden kelimeyi kur', Icons.abc,
      const Color(0xFFC7A0D9), (d) => KelimeOyunu(durum: d)),
  Modul('Canlı Hikâyeler', 'Sahne sahne canlandırmalar', Icons.movie,
      const Color(0xFFE58A6B), (d) => HikayeSayfasi(durum: d)),
  Modul('Kıssalar', 'Ders çıkarılacak anlatılar', Icons.menu_book, kVurgu,
      (d) => KissaSayfasi(durum: d)),
  Modul('İllere Göre Müzeler', 'Şehrindeki tarihi keşfet',
      Icons.account_balance, const Color(0xFF9FBF8F),
      (d) => MuzeSayfasi(durum: d)),
  Modul('Kelime Ara', 'Olay, kıssa ve müzelerde ara', Icons.search,
      const Color(0xFF8FB7C9), (d) => AramaSayfasi(durum: d)),
];

// İlkokulda oyunlar öne çıkar, lisede okuma ve sıralama.
const onerilen = [
  ['Canlı Hikâyeler', 'Eşleştirme', 'Kelime Bulmaca'],
  ['Yıl Bulmacası', 'Zaman Sıralama', 'Kıssalar'],
  ['Tarihteki Olaylar', 'Zaman Sıralama', 'Kıssalar'],
];

class _AnaSayfaState extends State<AnaSayfa> {
  final durum = Durum();
  DateTime tarih = DateTime.now();
  int? yil;
  String? tarihHatasi;
  final tarihKutusu = TextEditingController();

  void tarihYazildi() {
    final t = tarihCoz(tarihKutusu.text);
    setState(() {
      if (t == null) {
        tarihHatasi = 'Gün.ay ya da gün.ay.yıl yaz, örnek: 18.03.1915';
      } else {
        tarihHatasi = null;
        tarih = DateTime(2024, t.ay, t.gun);
        yil = t.yil;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    durum.yukle();
  }

  @override
  void dispose() {
    durum.dispose();
    tarihKutusu.dispose();
    super.dispose();
  }

  Future<void> tarihSec() async {
    final t = await showDatePicker(
      context: context,
      initialDate: tarih,
      firstDate: DateTime(2000),
      lastDate: DateTime(2035),
    );
    if (t != null) {
      tarihKutusu.clear();
      setState(() {
        tarih = t;
        yil = null;
        tarihHatasi = null;
      });
    }
  }

  void git(Modul m) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => m.sayfa(durum)));

  Widget ozetKarti(int olaySayisi) => Container(
        padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [kBar, kKart],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                spreadRadius: 2),
          ],
        ),
        child: Column(children: [
          const Text('BUGÜNÜN KEŞİF ÖZETİ',
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2)),
          const SizedBox(height: 18),
          ListenableBuilder(
            listenable: durum,
            builder: (_, __) => Row(children: [
              sayac('$olaySayisi', 'Günün Olayı', kParsomen),
              ayrac(),
              sayac('${durum.puan}', 'Puan', kVurgu),
              ayrac(),
              sayac('${durum.soru}/${olaylar.length}', 'Çözülen',
                  Colors.greenAccent),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: durum,
        builder: (context, _) {
          final gunun = olaylar
              .where((o) => o.gun == tarih.day && o.ay == tarih.month)
              .toList();
          final oneri = onerilen[durum.kademe];
          final sirali = [
            ...moduller.where((m) => oneri.contains(m.ad)),
            ...moduller.where((m) => !oneri.contains(m.ad)),
          ];
          return Scaffold(
            appBar: ustBar('Tarih Kâşifi', durum),
            drawer: Drawer(
              backgroundColor: kBar,
              child: SafeArea(
                child: ListView(children: [
                  const ListTile(
                    leading: Icon(Icons.history_edu, color: kVurgu, size: 32),
                    title: Text('Tarih Kâşifi',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                  ),
                  const Divider(color: Colors.white12),
                  for (final m in moduller)
                    ListTile(
                      leading: Icon(m.ikon, color: m.renk),
                      title: Text(m.ad),
                      onTap: () {
                        Navigator.pop(context);
                        git(m);
                      },
                    ),
                ]),
              ),
            ),
            body: sayfa([
              SegmentedButton<int>(
                segments: [
                  for (var i = 0; i < kademeler.length; i++)
                    ButtonSegment(value: i, label: Text(kademeler[i])),
                ],
                selected: {durum.kademe},
                onSelectionChanged: (s) => durum.kademeSec(s.first),
              ),
              const SizedBox(height: 14),
              ozetKarti(gunun.length),
              const SizedBox(height: 10),
              baslikYazi(tarih.month == DateTime.now().month &&
                      tarih.day == DateTime.now().day
                  ? 'Tarihte Bugün'
                  : 'Seçtiğin Günde Neler Oldu?'),
              TextField(
                key: const Key('tarihKutusu'),
                controller: tarihKutusu,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => tarihYazildi(),
                decoration: InputDecoration(
                  hintText: 'Tarih yaz: 18.03.1915 ya da 18 Mart',
                  errorText: tarihHatasi,
                  filled: true,
                  fillColor: kKart,
                  suffixIcon: IconButton(
                    tooltip: 'Tarihi getir',
                    icon: const Icon(Icons.search, color: kVurgu),
                    onPressed: tarihYazildi,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: tarihSec,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                    '${tarih.day} ${aylar[tarih.month - 1]} (tarih seç)'),
              ),
              const SizedBox(height: 10),
              for (final o in gunun) olayKarti(o, durum.kademe),
              if (durum.kademe == 0 && gunun.isEmpty)
                const Text(
                    'Bu gün için henüz olay eklenmedi. İnternet sonuçları ortaokul ve lisede gösterilir.',
                    style: TextStyle(color: Colors.white54)),
              if (durum.kademe > 0)
                VikiOlaylar(
                  key: ValueKey('${tarih.month}-${tarih.day}-$yil'),
                  ay: tarih.month,
                  gun: tarih.day,
                  yil: yil,
                ),
              baslikYazi('${kademeler[durum.kademe]} için önerilenler'),
              for (final m in sirali)
                satir(
                  baslik: m.ad,
                  alt: m.alt,
                  ikon: m.ikon,
                  renk: m.renk,
                  onTap: () => git(m),
                ),
            ]),
          );
        },
      );
}
