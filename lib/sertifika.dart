import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'durum.dart';
import 'indir_yerel.dart' if (dart.library.js_interop) 'indir_web.dart';
import 'ortak.dart';
import 'veri.dart';

/// Çağ finalini kazanana verilen, resim olarak kaydedilebilen belge.
class SertifikaSayfasi extends StatefulWidget {
  const SertifikaSayfasi({super.key, required this.cag});
  final int cag;

  @override
  State<SertifikaSayfasi> createState() => _SertifikaSayfasiState();
}

class _SertifikaSayfasiState extends State<SertifikaSayfasi> {
  final resim = GlobalKey();
  // Yazılan ad yalnızca belgede görünür, kaydedilmez.
  late final ad =
      TextEditingController(text: Kapsam.of(context).aktif?.ad ?? '');

  @override
  void dispose() {
    ad.dispose();
    super.dispose();
  }

  Future<void> kaydet() async {
    final kutu =
        resim.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final r = await kutu.toImage(pixelRatio: 4);
    final veri = await r.toByteData(format: ui.ImageByteFormat.png);
    r.dispose();
    indir('tarih-kasifi-sertifika.png',
        base64Encode(veri!.buffer.asUint8List()), 'image/png');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sertifika')),
        body: Govde(cocuklar: [
          RepaintBoundary(
              key: resim, child: Sertifika(ad: ad.text, cag: widget.cag)),
          const SizedBox(height: 14),
          TextField(
            key: const Key('sertifikaAdi'),
            controller: ad,
            maxLength: 30,
            decoration: const InputDecoration(
                hintText: 'Belgede yazacak ad', counterText: ''),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          const Aciklama('Buraya yazdığın ad kaydedilmez, yalnızca belgede '
              'görünür.'),
          if (indirVar)
            FilledButton.icon(
                onPressed: ad.text.trim().isEmpty ? null : kaydet,
                icon: const Icon(Icons.download),
                label: const Text('Resim olarak kaydet'))
          else
            const Text('Kaydetmek için ekran görüntüsü alabilirsin.',
                textAlign: TextAlign.center),
        ]),
      );
}

class Sertifika extends StatelessWidget {
  const Sertifika({super.key, required this.ad, required this.cag});
  final String ad;
  final int cag;

  @override
  Widget build(BuildContext context) {
    final t = DateTime.now();
    // Sabit ölçüde çizilir, ekrana sığacak kadar küçültülür.
    return FittedBox(
      child: Container(
        width: 560,
        height: 396,
        color: kMurekkep,
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(
              color: kKagit, border: Border.all(color: kAltin, width: 4)),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(children: [
                  Logo(boyut: 50),
                  SizedBox(height: 8),
                  Text('BAŞARI BELGESİ',
                      style: TextStyle(
                          color: kBakir,
                          fontSize: 28,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w900)),
                ]),
                Column(children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(ad.trim().isEmpty ? '…' : ad.trim(),
                        style: const TextStyle(
                            color: kMurekkep,
                            fontSize: 34,
                            fontWeight: FontWeight.w900)),
                  ),
                  Container(
                      width: 320,
                      height: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      color: kAltin),
                  Text(
                      '${caglar[cag]} Finali’ni başarıyla tamamlayarak\n'
                      '${caglar[cag]} tacını kazandı.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: kMurekkep, fontSize: 17, height: 1.5)),
                ]),
                Row(children: [
                  Expanded(
                      child: Text('${t.day} ${aylar[t.month - 1]} ${t.year}',
                          style: const TextStyle(color: kSoluk))),
                  const Icon(Icons.workspace_premium,
                      color: kAltin, size: 48),
                  const Expanded(
                      child: Text('Tarih Kâşifi • $kImza',
                          textAlign: TextAlign.end,
                          style: TextStyle(color: kSoluk))),
                ]),
              ]),
        ),
      ),
    );
  }
}
