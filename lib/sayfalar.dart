import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'ozel_gun.dart';
import 'ses.dart';
import 'veri.dart';
import 'derin_veri.dart';
import 'gun.dart';
import 'hikaye.dart';
import 'kisiler.dart';
import 'kissa.dart';
import 'harita.dart';
import 'serit.dart';
import 'muze_servisi.dart';
import 'muzeler.dart';

class KesfetEkrani extends StatefulWidget {
  const KesfetEkrani({super.key});

  @override
  State<KesfetEkrani> createState() => _KesfetEkraniState();
}

class _KesfetEkraniState extends State<KesfetEkrani> {
  String q = '';
  Map<String, OnayliListe> resmi = {};
  bool istendi = false;

  void ara(String v) {
    setState(() => q = kucuk(v.trim()));
    if (q.isEmpty || istendi) return;
    istendi = true;
    onayliGetir().then((l) {
      if (mounted) setState(() => resmi = l);
    }).catchError((Object _) {
      istendi = false;
    });
  }

  bool uyar(String s) => kucuk(s).contains(q);

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('Keşfet'),
        TextField(
          key: const Key('aramaKutusu'),
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Olay, kişi, yer, hikâye veya müze ara'),
          onChanged: ara,
        ),
        const SizedBox(height: 14),
        if (q.isEmpty) ...bolumler(context) else ...sonuclar(context),
      ]);

  List<Widget> bolumler(BuildContext context) => [
        const Baslik('Zaman ve mekân'),
        Izgara([
          ('Tarihte Bu Gün', 'Dilediğin güne git', Icons.today, kBakir,
              GunSayfasi(tarih: DateTime.now())),
          ('Tarih Haritası', 'Yerlere dokun, yolları izle', Icons.map, kYesil,
              const HaritaSayfasi()),
          ('Zaman Tüneli', 'Çağlara göre büyük olaylar', Icons.timeline,
              kMor, const ZamanTuneli()),
          ('Zaman Şeridi', 'Bizde ve dünyada aynı yıllar', Icons.view_timeline,
              kMurekkep, const SeritSayfasi()),
        ]),
        const Baslik('İnsanlar ve anlatılar'),
        const Izgara([
          ('İz Bırakanlar', 'Hükümdarlar, bilginler, sanatçılar', Icons.groups,
              kMurekkep, KisilerSayfasi()),
          ('Kıssalar', 'Gençlere ders veren anlatılar', Icons.menu_book,
              kBakir, KissaSayfasi()),
          ('Canlı Hikâyeler', 'Sahne sahne canlandırmalar',
              Icons.movie_filter, kMor, HikayeSayfasi()),
          ('Özel Günler', 'Bayramlar ve anma günleri', Icons.celebration,
              kYesil, OzelGunlerSayfasi()),
        ]),
      ];

  /// İl → müze adları; uygulamadaki kısa liste ve resmî liste birlikte.
  Map<String, List<String>> get tumMuzeler {
    final hepsi = {
      for (final e in muzeler.entries) e.key: [...e.value]
    };
    for (final e in resmi.entries) {
      final adlar = hepsi.putIfAbsent(e.key, () => []);
      for (final m in e.value.muzeler) {
        if (!adlar.any((a) => ayniMuze(a, m.ad, e.key))) adlar.add(m.ad);
      }
    }
    return hepsi;
  }

  List<Widget> sonuclar(BuildContext context) {
    final sonuc = <Widget>[
      for (final o in olaylar.where((o) => uyar('${o.baslik} ${o.detay}')))
        OlayKarti(olay: o),
      for (final k in kisiler.where((k) => uyar('${k.ad} ${k.hayat}')))
        KisiSatiri(kisi: k),
      for (final y
          in yerler.where((y) => uyar('${y.ad} ${y.baslik} ${y.bilgi}')))
        Satir(
            baslik: '${y.ad} • ${y.baslik}',
            alt: 'Haritada gör',
            ikon: Icons.map,
            onTap: () => git(context, HaritaSayfasi(ilkYer: y))),
      for (final h in hikayeler.where((h) => uyar('${h.baslik} ${h.ozet}')))
        Satir(
            baslik: h.baslik,
            alt: 'Canlı hikâye',
            ikon: Icons.movie_filter,
            renk: kMor,
            onTap: () => git(context, HikayeOynat(hikaye: h))),
      for (final k in kissalar.where((k) => uyar('${k.baslik} ${k.metin}')))
        KissaSatiri(kissa: k),
      for (final il in tumMuzeler.entries)
        for (final m in il.value)
          if (uyar('${il.key} $m'))
            Satir(
                baslik: m,
                alt: il.key,
                ikon: Icons.account_balance,
                onTap: () => git(context, IlSayfasi(il: il.key))),
    ];
    if (sonuc.isEmpty) return [const Text('Sonuç bulunamadı.')];
    return [
      Aciklama('${sonuc.length} sonuç'),
      ...sonuc.take(60),
    ];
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
        appBar: AppBar(
            title: const Text('Olay'), actions: [YildizDugmesi(olay.baslik)]),
        body: Govde(cocuklar: [
          DetayBasligi(
              ikon: Icons.flag,
              renk: kBakir,
              baslik: olay.baslik,
              alt: olay.tarih),
          Kart(
              child: Text(olay.metin(Kapsam.of(context).kademe),
                  style: const TextStyle(fontSize: 17, height: 1.5))),
          SesDugmesi(
              '${olay.baslik}. ${olay.metin(Kapsam.of(context).kademe)}',
              key: ValueKey(olay.baslik)),
          if (Kapsam.of(context).kademe == 2) ...[
            const Baslik('Derinlemesine'),
            Kart(
                renk: kVurgu,
                child: Text(olayDerin[olay.baslik]!,
                    style: const TextStyle(fontSize: 16, height: 1.5))),
          ],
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
  const ZamanTuneli({super.key, this.ilkCag = 3});
  final int ilkCag;

  @override
  State<ZamanTuneli> createState() => _ZamanTuneliState();
}

class _ZamanTuneliState extends State<ZamanTuneli> {
  late int cag = widget.ilkCag;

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
          Aciklama('${olaylar.where((o) => o.cag == cag).length} olay'),
          for (final o in olaylar.where((o) => o.cag == cag))
            OlayKarti(olay: o),
        ]),
      );
}
