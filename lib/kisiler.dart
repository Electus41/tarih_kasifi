import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'durum.dart';
import 'ortak.dart';
import 'ses.dart';
import 'sayfalar.dart';
import 'veri.dart';
import 'wiki.dart';

const _ikonlar = [
  Icons.workspace_premium,
  Icons.science,
  Icons.palette,
  Icons.shield,
  Icons.explore,
  Icons.public,
];
const _renkler = [kBakir, kYesil, kMor, kMurekkep, Color(0xFF9A6A12), kYesil];

/// Uzun metni okunur, çocuklara uygun paragraflara ayırır.
List<String> anlatimAyikla(String metin) => [
      for (final p in metin
          .split(RegExp(r'\n=+ *(Kaynakça|Dış bağlantılar|Ayrıca|Notlar).*'))
          .first
          .split('\n'))
        if (p.trim().length > 80 && uygunMu(p)) p.trim(),
    ].take(12).toList();

// Adı internet ansiklopedisinde farklı yazılan ya da birkaç anlama gelenler.
const _basliklar = {
  'Alaeddin Keykubad': 'I. Alâeddin Keykubad',
  'Cezeri': 'Cezerî',
  'Mevlana': 'Mevlânâ Celâleddîn-i Rûmî',
  'Baki': 'Bâkî',
  'Dede Efendi': 'Hammâmîzâde İsmâil Dede Efendi',
  'Gutenberg': 'Johannes Gutenberg',
  'İbn Heysem': 'İbnü\'l-Heysem',
};

Future<List<String>> _anlatimGetir(String ad) async {
  final y = await http.get(Uri.https('tr.wikipedia.org', '/w/api.php', {
    'action': 'query',
    'prop': 'extracts',
    'explaintext': '1',
    'redirects': '1',
    'titles': _basliklar[ad] ?? ad,
    'format': 'json',
    'origin': '*',
  })).timeout(const Duration(seconds: 12));
  final sayfalar = (jsonDecode(utf8.decode(y.bodyBytes))['query']['pages']
      as Map<String, dynamic>);
  return anlatimAyikla(sayfalar.values.first['extract'] as String? ?? '');
}

// Testlerde sahte veri verebilmek için değiştirilebilir.
Future<List<String>> Function(String ad) anlatimGetir = _anlatimGetir;

class KisiSatiri extends StatelessWidget {
  const KisiSatiri({super.key, required this.kisi});
  final Kisi kisi;

  @override
  Widget build(BuildContext context) => Satir(
        baslik: kisi.ad,
        alt: '${kisi.unvan} • ${kisi.donem}',
        ikon: _ikonlar[kisi.kategori],
        renk: _renkler[kisi.kategori],
        onTap: () => git(context, KisiSayfasi(kisi: kisi)),
      );
}

class KisilerSayfasi extends StatefulWidget {
  const KisilerSayfasi({super.key});

  @override
  State<KisilerSayfasi> createState() => _KisilerSayfasiState();
}

class _KisilerSayfasiState extends State<KisilerSayfasi> {
  int? kategori;
  String q = '';

  @override
  Widget build(BuildContext context) {
    final liste = [
      for (final k in kisiler)
        if ((kategori == null || k.kategori == kategori) &&
            kucuk('${k.ad} ${k.unvan} ${k.hayat}').contains(q))
          k
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('İz Bırakanlar')),
      body: Govde(cocuklar: [
        TextField(
          key: const Key('kisiKutusu'),
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search), hintText: 'Kişi ara'),
          onChanged: (v) => setState(() => q = kucuk(v.trim())),
        ),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (var i = 0; i < kategoriler.length; i++)
            ChoiceChip(
              label: Text(kategoriler[i]),
              selected: kategori == i,
              onSelected: (s) => setState(() => kategori = s ? i : null),
            ),
        ]),
        const SizedBox(height: 10),
        Text('${liste.length} kişi', style: const TextStyle(color: kSoluk)),
        const SizedBox(height: 8),
        for (final k in liste) KisiSatiri(kisi: k),
      ]),
    );
  }
}

class KisiSayfasi extends StatefulWidget {
  const KisiSayfasi({super.key, required this.kisi});
  final Kisi kisi;

  @override
  State<KisiSayfasi> createState() => _KisiSayfasiState();
}

class _KisiSayfasiState extends State<KisiSayfasi> {
  Future<List<String>>? anlatim;

  void yukle() {
    setState(() {
      anlatim = anlatimGetir(widget.kisi.ad);
    });
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.kisi;
    final kademe = Kapsam.of(context).kademe;
    final benzer = [
      for (final b in kisiler)
        if (b.kategori == k.kategori && b.ad != k.ad) b
    ]..shuffle();
    return Scaffold(
      appBar: AppBar(actions: [YildizDugmesi(k.ad)]),
      body: Govde(cocuklar: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: _renkler[k.kategori],
              borderRadius: BorderRadius.circular(24)),
          child: Column(children: [
            Icon(_ikonlar[k.kategori], size: 56, color: kKagit),
            const SizedBox(height: 8),
            Text(k.ad,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w900)),
            Text('${k.unvan} • ${k.donem}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white)),
          ]),
        ),
        const Baslik('Kısaca'),
        Kart(
            child: Text(k.hayat,
                style: const TextStyle(fontSize: 17, height: 1.5))),
        SesDugmesi('${k.ad}. ${k.hayat}'),
        const Baslik('Biliyor muydun?'),
        Kart(
          renk: const Color(0xFFFFF1D6),
          child: Text(k.bilgi,
              style: const TextStyle(fontSize: 16, height: 1.5)),
        ),
        // İnternetten gelen uzun metin ilkokul profiline gösterilmez.
        if (kademe > 0) ...[
          const Baslik('Ayrıntılı anlatım'),
          if (anlatim == null)
            OutlinedButton.icon(
              onPressed: yukle,
              icon: const Icon(Icons.menu_book),
              label: const Text('Devamını oku'),
            )
          else
            FutureBuilder<List<String>>(
              future: anlatim,
              builder: (context, s) {
                if (s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                final p = s.data ?? const <String>[];
                if (p.isEmpty) {
                  return TextButton(
                    onPressed: yukle,
                    child: const Text('Anlatım alınamadı. Tekrar dene'),
                  );
                }
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final y in p)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(y,
                              style: const TextStyle(height: 1.55)),
                        ),
                    ]);
              },
            ),
        ],
        const Baslik('Bunlara da bak'),
        for (final b in benzer.take(3)) KisiSatiri(kisi: b),
      ]),
    );
  }
}
