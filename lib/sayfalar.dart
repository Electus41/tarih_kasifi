import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'veri.dart';
import 'gun.dart';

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
        Satir(
            baslik: k.baslik,
            alt: k.metin,
            ikon: Icons.menu_book,
            renk: kAltin,
            onTap: () => git(context, const KissaSayfasi())),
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
          Chip(label: Text(caglar[olay.cag])),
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
          const SizedBox(height: 14),
          for (final o in olaylar.where((o) => o.cag == cag))
            OlayKarti(olay: o),
        ]),
      );
}

class KisiSatiri extends StatelessWidget {
  const KisiSatiri({super.key, required this.kisi});
  final Kisi kisi;

  @override
  Widget build(BuildContext context) => Satir(
        baslik: kisi.ad,
        alt: '${kisi.unvan} • ${kisi.donem}',
        ikon: Icons.person,
        renk: kMurekkep,
        onTap: () => showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (_) => Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                        child: Text(kisi.ad,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w800))),
                    YildizDugmesi(kisi.ad),
                  ]),
                  Text('${kisi.unvan} • ${kisi.donem}',
                      style: const TextStyle(color: kSoluk)),
                  const SizedBox(height: 14),
                  Text(kisi.hayat,
                      style: const TextStyle(fontSize: 16, height: 1.5)),
                ]),
          ),
        ),
      );
}

class KisilerSayfasi extends StatelessWidget {
  const KisilerSayfasi({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('İz Bırakanlar')),
        body: Govde(cocuklar: [
          for (final k in kisiler) KisiSatiri(kisi: k),
        ]),
      );
}

class KissaSayfasi extends StatelessWidget {
  const KissaSayfasi({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kıssalar')),
        body: Govde(cocuklar: [
          for (final k in kissalar)
            Kart(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(k.tur.toUpperCase(),
                        style: const TextStyle(
                            color: kBakir,
                            fontSize: 11,
                            fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(k.baslik,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Text(k.metin, style: const TextStyle(height: 1.5)),
                    const SizedBox(height: 10),
                    Text('Ders: ${k.ders}',
                        style: const TextStyle(
                            color: kYesil, fontWeight: FontWeight.w700)),
                  ]),
            ),
        ]),
      );
}

const _resimler = {
  'kale': Icons.castle,
  'gemi': Icons.sailing,
  'dag': Icons.terrain,
  'bayrak': Icons.flag,
  'yol': Icons.route,
  'meclis': Icons.account_balance,
  'cocuk': Icons.child_care,
  'tablet': Icons.grid_on,
  'kalem': Icons.edit,
  'kitap': Icons.auto_stories,
  'cami': Icons.mosque,
  'yildiz': Icons.auto_awesome,
};

class HikayeSayfasi extends StatefulWidget {
  const HikayeSayfasi({super.key});

  @override
  State<HikayeSayfasi> createState() => _HikayeSayfasiState();
}

class _HikayeSayfasiState extends State<HikayeSayfasi> {
  int h = 0, sahne = 0;

  @override
  Widget build(BuildContext context) {
    final sahneler = hikayeler[h].sahneler;
    final s = sahneler[sahne];
    return Scaffold(
      appBar: AppBar(title: const Text('Canlı Hikâyeler')),
      body: Govde(cocuklar: [
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (var i = 0; i < hikayeler.length; i++)
            ChoiceChip(
              label: Text(hikayeler[i].baslik),
              selected: h == i,
              onSelected: (_) => setState(() {
                h = i;
                sahne = 0;
              }),
            ),
        ]),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          child: Container(
            key: ValueKey('$h-$sahne'),
            height: 340,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kMurekkep, kMor]),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.elasticOut,
                    builder: (_, t, c) => Transform.scale(scale: t, child: c),
                    child: Icon(_resimler[s.$1], size: 130, color: kAltin),
                  ),
                  const SizedBox(height: 24),
                  Text(s.$2,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 19, height: 1.4)),
                ]),
          ),
        ),
        const SizedBox(height: 14),
        LinearProgressIndicator(
            value: (sahne + 1) / sahneler.length, color: kBakir),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: () =>
              setState(() => sahne = (sahne + 1) % sahneler.length),
          child: Text(sahne == sahneler.length - 1
              ? 'Baştan izle'
              : 'Sonraki sahne'),
        ),
      ]),
    );
  }
}
