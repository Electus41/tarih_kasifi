import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'muze_servisi.dart';
import 'ortak.dart';
import 'veri.dart';

class MuzeEkrani extends StatefulWidget {
  const MuzeEkrani({super.key});

  @override
  State<MuzeEkrani> createState() => _MuzeEkraniState();
}

class _MuzeEkraniState extends State<MuzeEkrani> {
  String q = '';

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('İllere Göre Müzeler'),
        TextField(
          key: const Key('ilKutusu'),
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search), hintText: 'İl ara'),
          onChanged: (v) => setState(() => q = kucuk(v.trim())),
        ),
        const SizedBox(height: 12),
        for (final il in iller.where((il) => kucuk(il).contains(q)))
          Satir(
            baslik: il,
            alt: 'Müzeleri gör',
            ikon: Icons.location_city,
            onTap: () => git(context, IlSayfasi(il: il)),
          ),
      ]);
}

class IlSayfasi extends StatefulWidget {
  const IlSayfasi({super.key, required this.il});
  final String il;

  @override
  State<IlSayfasi> createState() => _IlSayfasiState();
}

class _IlSayfasiState extends State<IlSayfasi> {
  late Future<OnayliListe?> onayli =
      onayliGetir().then((m) => m[widget.il]);
  // Yalnızca doğrulanmış listesi olmayan illerde çağrılır.
  late Future<List<Muze>> istek = muzeGetir(widget.il);

  Future<void> haritadaAc(String konum) => launchUrl(
      Uri.https(
          'www.google.com', '/maps/search/', {'api': '1', 'query': konum}),
      mode: LaunchMode.externalApplication);

  Widget satir(Muze m) => Satir(
        baslik: m.ad,
        alt: 'Haritada aç',
        ikon: Icons.account_balance,
        onTap: () => haritadaAc(m.konum),
        son: const Icon(Icons.map_outlined, color: kBakir),
      );

  /// İnternet listesine, orada adı geçmeyen seçme müzeleri ekler.
  List<Muze> birlestir(List<Muze> gelen) {
    final adlar = gelen.map((m) => kucuk(m.ad)).toSet();
    return [
      ...gelen,
      for (final ad in muzeler[widget.il] ?? const <String>[])
        if (!adlar.contains(kucuk(ad))) (ad: ad, konum: '$ad, ${widget.il}'),
    ];
  }

  Widget onayliKart(OnayliMuze m) => Kart(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(m.ad,
              style: const TextStyle(
                  color: kMurekkep,
                  fontWeight: FontWeight.w700,
                  fontSize: 16)),
          const SizedBox(height: 4),
          Text([m.ilce, m.tur, m.adres].where((s) => s.isNotEmpty).join(' • '),
              style: const TextStyle(color: kSoluk, fontSize: 13)),
          if (m.uyari.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(m.uyari, style: const TextStyle(color: kBakir)),
            ),
          Wrap(spacing: 8, children: [
            TextButton.icon(
              onPressed: () => haritadaAc('${m.ad}, ${m.ilce} ${widget.il}'),
              icon: const Icon(Icons.map_outlined),
              label: const Text('Harita'),
            ),
            if (m.web.isNotEmpty)
              TextButton.icon(
                onPressed: () => launchUrl(Uri.parse(m.web),
                    mode: LaunchMode.externalApplication),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Kaynak'),
              ),
          ]),
        ]),
      );

  Widget otomatikListe() => FutureBuilder<List<Muze>>(
            future: istek,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final liste = birlestir(s.data ?? const []);
              return Column(children: [
                if (s.hasError) ...[
                  const Text('Tam liste alınamadı. İnternetini kontrol et.'),
                  TextButton(
                    onPressed: () => setState(() {
                      istek = muzeGetir(widget.il);
                    }),
                    child: const Text('Tekrar dene'),
                  ),
                ] else
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text('${liste.length} müze • henüz doğrulanmadı'),
                  ),
                for (final m in liste) satir(m),
              ]);
            },
          );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('${widget.il} Müzeleri')),
        body: Govde(cocuklar: [
          const Text('Gitmeden önce müzenin açık olduğunu kontrol et.',
              style: TextStyle(color: kSoluk, fontSize: 12)),
          const SizedBox(height: 10),
          FutureBuilder<OnayliListe?>(
            future: onayli,
            builder: (context, o) {
              if (o.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final liste = o.data;
              if (liste == null) return otomatikListe();
              return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                      '${liste.muzeler.length} müze • son kontrol ${liste.kontrol}'),
                ),
                for (final m in liste.muzeler) onayliKart(m),
              ]);
            },
          ),
        ]),
      );
}
