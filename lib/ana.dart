import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'veri.dart';
import 'wiki.dart';
import 'gun.dart';
import 'gorev.dart';
import 'hikaye.dart';
import 'sayfalar.dart';
import 'oyunlar.dart';

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  final kutu = TextEditingController();
  String? hata;

  @override
  void dispose() {
    kutu.dispose();
    super.dispose();
  }

  void ara() {
    final t = tarihCoz(kutu.text);
    setState(() => hata = t == null ? 'Örnek: 18.03.1915 ya da 18 Mart' : null);
    if (t != null) {
      git(context,
          GunSayfasi(tarih: DateTime(2024, t.ay, t.gun), yil: t.yil));
    }
  }

  Widget kisayol(String ad, IconData ikon, Color renk, Widget hedef) =>
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Kart(
            onTap: () => git(context, hedef),
            child: Column(children: [
              Icon(ikon, color: renk, size: 28),
              const SizedBox(height: 8),
              FittedBox(
                  child: Text(ad,
                      style: const TextStyle(
                          color: kMurekkep, fontWeight: FontWeight.w700))),
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final durum = Kapsam.of(context);
    final bugun = DateTime.now();
    final olay = yaklasanOlay(bugun);
    final bugunMu = olay.gun == bugun.day && olay.ay == bugun.month;
    return Govde(cocuklar: [
      Row(children: [
        const Logo(boyut: 44),
        const SizedBox(width: 12),
        const Expanded(
          child: Text('Tarih Kâşifi',
              style: TextStyle(
                  color: kMurekkep,
                  fontSize: 22,
                  fontWeight: FontWeight.w900)),
        ),
        Chip(
          backgroundColor: Colors.white,
          avatar: const Icon(Icons.star, color: kAltin),
          label: Text('${durum.puan}'),
        ),
      ]),
      const SizedBox(height: 18),
      Kart(
        renk: kMurekkep,
        onTap: () => git(context, OlaySayfasi(olay: olay)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(bugunMu ? 'GÜNÜN OLAYI' : 'SIRADAKİ YIL DÖNÜMÜ',
              style: const TextStyle(
                  color: kAltin,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(olay.baslik,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(olay.tarih, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 10),
          Text(olay.metin(durum.kademe),
              style: const TextStyle(color: Colors.white, height: 1.4)),
        ]),
      ),
      const GorevKarti(),
      const Baslik('Bir güne yolculuk'),
      TextField(
        key: const Key('tarihKutusu'),
        controller: kutu,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => ara(),
        decoration: InputDecoration(
          hintText: 'Tarih yaz: 29 Mayıs 1453',
          errorText: hata,
          prefixIcon: const Icon(Icons.calendar_month),
          suffixIcon: IconButton(
              tooltip: 'Tarihi getir',
              icon: const Icon(Icons.arrow_circle_right, color: kBakir),
              onPressed: ara),
        ),
      ),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          onPressed: () => git(context, GunSayfasi(tarih: bugun)),
          child: Text('Bugün (${bugun.day} ${aylar[bugun.month - 1]}) neler oldu?'),
        ),
      ),
      const SizedBox(height: 6),
      Row(children: [
        kisayol('Zaman Tüneli', Icons.timeline, kYesil, const ZamanTuneli()),
        kisayol('Hikâyeler', Icons.movie_filter, kMor, const HikayeSayfasi()),
        kisayol('Yarışma', Icons.emoji_events, kBakir, const YarismaOyunu()),
      ]),
    ]);
  }
}
