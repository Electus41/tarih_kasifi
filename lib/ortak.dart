import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'veri.dart';

// Düzen Yıllık Planlama projesinden, renkler tarih temasına göre.
const kVurgu = Color(0xFFE0B45C); // eski altın
const kBar = Color(0xFF17110E); // koyu mürekkep
const kZemin = Color(0xFF3A1F1C); // bordo
const kKart = Color(0xFF261B17); // deri kahvesi
const kParsomen = Color(0xFFF1E3C6);

class Durum extends ChangeNotifier {
  int puan = 0, soru = 0, kademe = 1;
  int? secim;
  SharedPreferences? _kayit;

  Future<void> yukle() async {
    final k = await SharedPreferences.getInstance();
    _kayit = k;
    puan = k.getInt('puan') ?? 0;
    soru = k.getInt('soru') ?? 0;
    kademe = k.getInt('kademe') ?? 1;
    notifyListeners();
  }

  void _kaydet() {
    _kayit?.setInt('puan', puan);
    _kayit?.setInt('soru', soru);
    _kayit?.setInt('kademe', kademe);
    notifyListeners();
  }

  void puanEkle(int p) {
    puan += p;
    _kaydet();
  }

  void kademeSec(int k) {
    kademe = k;
    _kaydet();
  }

  void cevapla(int yil) {
    if (secim != null || soru >= olaylar.length) return;
    secim = yil;
    if (yil == olaylar[soru].yil) puan += 10;
    _kaydet();
  }

  void sonraki() {
    soru++;
    secim = null;
    _kaydet();
  }

  void bastan() {
    soru = 0;
    secim = null;
    _kaydet();
  }
}

PreferredSizeWidget ustBar(String baslik, Durum durum) => AppBar(
      title: Row(children: [
        const CircleAvatar(
          radius: 17,
          backgroundColor: kParsomen,
          child: Icon(Icons.history_edu, color: kZemin, size: 21),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(baslik,
              overflow: TextOverflow.ellipsis,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ]),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: ListenableBuilder(
            listenable: durum,
            builder: (_, __) => Chip(
              backgroundColor: kKart,
              avatar: const Icon(Icons.star, color: kVurgu),
              label: Text('${durum.puan}'),
            ),
          ),
        ),
      ],
    );

// Telefon düzeni, geniş ekranda ortalanır.
Widget sayfa(List<Widget> cocuklar) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(padding: const EdgeInsets.all(16), children: cocuklar),
      ),
    );

Widget satir({
  required String baslik,
  required String alt,
  required IconData ikon,
  required Color renk,
  VoidCallback? onTap,
}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: kKart,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: renk.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(ikon, color: renk, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(baslik,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 2),
                      Text(alt,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.white60)),
                    ]),
              ),
              if (onTap != null)
                const Icon(Icons.arrow_forward_ios,
                    size: 16, color: Colors.white54),
            ]),
          ),
        ),
      ),
    );

Widget olayKarti(Olay o, int kademe) => Card(
      color: kKart,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: kVurgu.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: kVurgu.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: kVurgu.withValues(alpha: 0.5)),
            ),
            child: Text('${o.yil}',
                style: const TextStyle(
                    color: kVurgu,
                    fontSize: 12,
                    fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          Text(o.baslik,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('${o.gun} ${aylar[o.ay - 1]} ${o.yil}',
              style: const TextStyle(color: kParsomen, fontSize: 12)),
          const SizedBox(height: 4),
          Text(o.metinler[kademe],
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ]),
      ),
    );

Widget sayac(String deger, String ad, Color renk) => Expanded(
      child: Column(children: [
        Text(deger,
            style: TextStyle(
                color: renk, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(ad, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    );

Widget ayrac() => Container(height: 30, width: 1, color: Colors.white24);

Widget baslikYazi(String s) => Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Text(s,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
