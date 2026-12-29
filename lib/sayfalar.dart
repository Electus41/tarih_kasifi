import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'ses.dart';
import 'veri.dart';
import 'gun.dart';
import 'hikaye.dart';
import 'kisiler.dart';
import 'kissa.dart';
import 'harita.dart';
import 'serit.dart';

class KesfetEkrani extends StatefulWidget {
  const KesfetEkrani({super.key});

  @override
  State<KesfetEkrani> createState() => _KesfetEkraniState();
}

class _KesfetEkraniState extends State<KesfetEkrani> {
  String q = '';

  bool uyar(String s) => kucuk(s).contains(q);

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('Keşfet'),
        TextField(
          key: const Key('aramaKutusu'),
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Olay, kişi, kıssa veya müze ara'),
          onChanged: (v) => setState(() => q = kucuk(v.trim())),
        ),
        const SizedBox(height: 14),
        if (q.isEmpty) ...bolumler(context) else ...sonuclar(context),
      ]);

  List<Widget> bolumler(BuildContext context) => [
        for (final (ad, alt, ikon, renk, Widget hedef) in [
          ('Tarihte Bu Gün', 'Dilediğin güne git', Icons.today, kBakir,
              GunSayfasi(tarih: DateTime.now())),
          ('Tarih Haritası', 'Yerlere dokun, yolları izle', Icons.map,
              kYesil, const HaritaSayfasi()),
          ('Zaman Şeridi', 'Bizde ve dünyada aynı yıllar', Icons.view_timeline,
              kBakir, const SeritSayfasi()),
          ('Zaman Tüneli', 'Çağlara göre büyük olaylar', Icons.timeline,
              kYesil, const ZamanTuneli()),
          ('İz Bırakanlar', 'Hükümdarlar, bilginler, sanatçılar',
              Icons.groups, kMurekkep, const KisilerSayfasi()),
          ('Kıssalar', 'Gençlere ders veren anlatılar', Icons.menu_book,
              kAltin, const KissaSayfasi()),
          ('Canlı Hikâyeler', 'Sahne sahne canlandırmalar',
              Icons.movie_filter, kMor, const HikayeSayfasi()),
        ])
          Satir(
              baslik: ad,
              alt: alt,
              ikon: ikon,
              renk: renk,
              onTap: () => git(context, hedef)),
      ];

  List<Widget> sonuclar(BuildContext context) {
    final sonuc = <Widget>[
      for (final o in olaylar.where((o) => uyar('${o.baslik} ${o.detay}')))
        OlayKarti(olay: o),
      for (final k in kisiler.where((k) => uyar('${k.ad} ${k.hayat}')))
        KisiSatiri(kisi: k),
      for (final k in kissalar.where((k) => uyar('${k.baslik} ${k.metin}')))
        KissaSatiri(kissa: k),
      for (final il in muzeler.entries)
        for (final m in il.value)
          if (uyar('${il.key} $m'))
            Satir(baslik: m, alt: il.key, ikon: Icons.account_balance),
    ];
    return sonuc.isEmpty ? [const Text('Sonuç bulunamadı.')] : sonuc;
  }
}

class YildizDugmesi extends StatelessWidget {
  const YildizDugmesi(this.ad, {super.key});
  final String ad;

  @override
  Widget build(BuildContext context) {
    final durum = Kapsam.of(context);
    final secili = durum.favoriler.contains(ad);
    return IconButton(
      tooltip: secili ? 'Favorilerden çıkar' : 'Favorilere ekle',
      icon: Icon(secili ? Icons.bookmark : Icons.bookmark_border,
          color: kBakir),
      onPressed: () => durum.favoriDegistir(ad),
    );
  }
}

class OlayKarti extends StatelessWidget {
  const OlayKarti({super.key, required this.olay});
  final Olay olay;

  @override
  Widget build(BuildContext context) => Satir(
        baslik: olay.baslik,
        alt: olay.tarih,
        ikon: Icons.flag,
        renk: kBakir,
        onTap: () => git(context, OlaySayfasi(olay: olay)),
      );
}

class OlaySayfasi extends StatelessWidget {
  const OlaySayfasi({super.key, required this.olay});
  final Olay olay;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(actions: [YildizDugmesi(olay.baslik)]),
        body: Govde(cocuklar: [
          Text(olay.tarih,
              style: const TextStyle(
                  color: kBakir, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(olay.baslik,
              style: const TextStyle(
                  color: kMurekkep,
                  fontSize: 26,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          Kart(
              child: Text(olay.metin(Kapsam.of(context).kademe),
                  style: const TextStyle(fontSize: 17, height: 1.5))),
          SesDugmesi(
              '${olay.baslik}. ${olay.metin(Kapsam.of(context).kademe)}',
              key: ValueKey(olay.baslik)),
          Chip(label: Text(caglar[olay.cag])),
          Row(children: [
            for (final (yazi, komsu) in [
              ('← Önceki olay', olaylar.indexOf(olay) - 1),
              ('Sonraki olay →', olaylar.indexOf(olay) + 1),
            ])
              Expanded(
                child: TextButton(
                  onPressed: komsu < 0 || komsu >= olaylar.length
                      ? null
                      : () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  OlaySayfasi(olay: olaylar[komsu]))),
                  child: Text(yazi),
                ),
              ),
          ]),
          if (olay.gun != null)
            TextButton(
              onPressed: () => git(context,
                  GunSayfasi(tarih: DateTime(2024, olay.ay!, olay.gun!))),
              child: const Text('Aynı gün başka neler oldu?'),
            ),
        ]),
      );
}

class ZamanTuneli extends StatefulWidget {
  const ZamanTuneli({super.key});

  @override
  State<ZamanTuneli> createState() => _ZamanTuneliState();
}

class _ZamanTuneliState extends State<ZamanTuneli> {
  int cag = 3;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Zaman Tüneli')),
        body: Govde(cocuklar: [
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < caglar.length; i++)
              ChoiceChip(
                  label: Text(caglar[i]),
                  selected: cag == i,
                  onSelected: (_) => setState(() => cag = i)),
          ]),
          const SizedBox(height: 10),
          Text('${olaylar.where((o) => o.cag == cag).length} olay',
              style: const TextStyle(color: kSoluk)),
          const SizedBox(height: 8),
          for (final o in olaylar.where((o) => o.cag == cag))
            OlayKarti(olay: o),
        ]),
      );
}
