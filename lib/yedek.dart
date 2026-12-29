import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'durum.dart';
import 'indir_yerel.dart' if (dart.library.js_interop) 'indir_web.dart';
import 'ortak.dart';

/// Ebeveyn bölümünden açılır: puan ve kayıtları başka cihaza taşır.
class YedekSayfasi extends StatefulWidget {
  const YedekSayfasi({super.key});

  @override
  State<YedekSayfasi> createState() => _YedekSayfasiState();
}

class _YedekSayfasiState extends State<YedekSayfasi> {
  final kutu = TextEditingController();
  String? hata;

  @override
  void dispose() {
    kutu.dispose();
    super.dispose();
  }

  void bildir(String yazi) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(yazi)));

  Future<void> yukle(String kod) async {
    final d = Kapsam.of(context);
    final adlar = yedekAdlari(kod);
    setState(() => hata = adlar == null ? 'Bu geçerli bir yedek değil.' : null);
    if (adlar == null) return;
    final evet = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Yedek yüklensin mi?'),
        content: Text('Yedekteki profiller: ${adlar.join(', ')}.\n\n'
            'Bu cihazdaki şimdiki profillerin yerine geçer.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Vazgeç')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Yükle')),
        ],
      ),
    );
    if (evet != true || !mounted) return;
    d.yedekYukle(kod);
    kutu.clear();
    bildir('Yedek yüklendi.');
  }

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Yedekleme')),
      body: Govde(cocuklar: [
        const Aciklama('Puanlar yalnızca bu cihazda durur. Telefon değişirse '
            'ya da tarayıcı verisi silinirse kaybolmaması için yedek al.'),
        const Baslik('Yedek al'),
        if (indirVar) ...[
          FilledButton.icon(
              onPressed: () => indir('tarih-kasifi-yedek.txt',
                  base64Encode(utf8.encode(d.yedekKodu())), 'text/plain'),
              icon: const Icon(Icons.download),
              label: const Text('Yedek dosyasını kaydet')),
          const SizedBox(height: 10),
        ],
        OutlinedButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: d.yedekKodu()));
              bildir('Yedek kopyalandı. Kendine mesaj olarak gönderebilirsin.');
            },
            icon: const Icon(Icons.copy),
            label: const Text('Yedek kodunu kopyala')),
        const SizedBox(height: 10),
        const Aciklama('Yedekte takma adlar, puanlar ve ilerleme bulunur. '
            'Ebeveyn PIN’i bulunmaz.'),
        const Baslik('Yedekten geri yükle'),
        if (indirVar) ...[
          OutlinedButton.icon(
              onPressed: () async {
                final metin = await dosyaSec();
                if (mounted) await yukle(metin);
              },
              icon: const Icon(Icons.upload_file),
              label: const Text('Yedek dosyası seç')),
          const SizedBox(height: 10),
        ],
        TextField(
          key: const Key('yedekKutusu'),
          controller: kutu,
          minLines: 2,
          maxLines: 4,
          decoration: InputDecoration(
              hintText: 'Yedek kodunu buraya yapıştır', errorText: hata),
        ),
        const SizedBox(height: 10),
        FilledButton(
            onPressed: () => yukle(kutu.text),
            child: const Text('Kodu yükle')),
      ]),
    );
  }
}
