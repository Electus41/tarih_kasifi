import 'package:flutter/material.dart';
import 'ortak.dart';
import 'veri.dart';

class OlaylarSayfasi extends StatelessWidget {
  const OlaylarSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  Widget build(BuildContext context) {
    final sirali = [...olaylar]..sort((a, b) => a.yil.compareTo(b.yil));
    return Scaffold(
      appBar: ustBar('Tarihteki Olaylar', durum),
      body: sayfa([for (final o in sirali) olayKarti(o, durum.kademe)]),
    );
  }
}

class KissaSayfasi extends StatelessWidget {
  const KissaSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ustBar('Kıssalar', durum),
        body: sayfa([
          for (final k in kissalar)
            satir(
              baslik: '${k.baslik} (${k.tur})',
              alt: '${k.metin}\nDers: ${k.ders}',
              ikon: Icons.menu_book,
              renk: kVurgu,
            ),
        ]),
      );
}

class MuzeSayfasi extends StatefulWidget {
  const MuzeSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  State<MuzeSayfasi> createState() => _MuzeSayfasiState();
}

class _MuzeSayfasiState extends State<MuzeSayfasi> {
  String il = '';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: ustBar('Müzeler', widget.durum),
        body: sayfa([
          TextField(
            decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search), hintText: 'İl ara'),
            onChanged: (v) => setState(() => il = kucuk(v.trim())),
          ),
          const SizedBox(height: 12),
          for (final m in muzeler.entries.where((m) => kucuk(m.key).contains(il)))
            satir(
              baslik: m.value,
              alt: m.key,
              ikon: Icons.account_balance,
              renk: kVurgu,
            ),
        ]),
      );
}

class AramaSayfasi extends StatefulWidget {
  const AramaSayfasi({super.key, required this.durum});
  final Durum durum;

  @override
  State<AramaSayfasi> createState() => _AramaSayfasiState();
}

class _AramaSayfasiState extends State<AramaSayfasi> {
  String q = '';

  bool uyar(String s) => kucuk(s).contains(q);

  @override
  Widget build(BuildContext context) {
    final bos = q.isEmpty;
    final o = bos
        ? <Olay>[]
        : olaylar
            .where((o) => uyar('${o.baslik} ${o.metinler.join(' ')}'))
            .toList();
    final k = bos
        ? <Kissa>[]
        : kissalar.where((k) => uyar('${k.baslik} ${k.metin}')).toList();
    final m = bos
        ? <MapEntry<String, String>>[]
        : muzeler.entries.where((m) => uyar('${m.key} ${m.value}')).toList();
    return Scaffold(
      appBar: ustBar('Kelime Ara', widget.durum),
      body: sayfa([
        TextField(
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search), hintText: 'Bir kelime yaz'),
          onChanged: (v) => setState(() => q = kucuk(v.trim())),
        ),
        const SizedBox(height: 12),
        if (!bos && o.isEmpty && k.isEmpty && m.isEmpty)
          const Text('Sonuç bulunamadı.'),
        for (final x in o) olayKarti(x, widget.durum.kademe),
        for (final x in k)
          satir(
              baslik: x.baslik,
              alt: x.metin,
              ikon: Icons.menu_book,
              renk: kVurgu),
        for (final x in m)
          satir(
              baslik: x.value,
              alt: x.key,
              ikon: Icons.account_balance,
              renk: kVurgu),
      ]),
    );
  }
}
