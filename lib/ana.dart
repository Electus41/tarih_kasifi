import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'ozel_gun.dart';
import 'kasif.dart';
import 'tekrar.dart';
import 'veri.dart';
import 'wiki.dart';
import 'gun.dart';
import 'gorev.dart';
import 'haftalik.dart';
import 'harita.dart';
import 'hikaye.dart';
import 'sayfalar.dart';
import 'yarisma.dart';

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

  @override
  Widget build(BuildContext context) {
    final durum = Kapsam.of(context);
    final bugun = DateTime.now();
    final olay = yaklasanOlay(bugun);
    final ozel = ozelGun(bugun);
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
        Tooltip(
          message: 'Kâşifim',
          child: InkWell(
            onTap: () => git(context, const KasifSayfasi()),
            child: KasifResmi(durum.kasif, boyut: 40, kiz: durum.kiz),
          ),
        ),
        const SizedBox(width: 8),
        Chip(
          backgroundColor: Colors.white,
          avatar: const Icon(Icons.star, color: kAltin),
          label: Text('${durum.puan}'),
        ),
      ]),
      const SizedBox(height: 18),
      if (ozel != null) OzelGunKarti(ozel),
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
      const HaftalikKarti(),
      if (!durum.okulGizli && durum.tekrarZamani.isNotEmpty)
        const TekrarKarti(),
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
      const Izgara([
        ('Zaman Tüneli', 'Büyük olaylar', Icons.timeline, kYesil,
            ZamanTuneli()),
        ('Hikâyeler', 'Canlandırmalar', Icons.movie_filter, kMor,
            HikayeSayfasi()),
        ('Yarışma', 'Kolaydan zora 12 soru', Icons.emoji_events, kBakir,
            YarismaOyunu()),
        ('Harita', 'Yolları izle', Icons.map, kMurekkep, HaritaSayfasi()),
      ]),
    ]);
  }
}
