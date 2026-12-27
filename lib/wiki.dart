import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'ortak.dart';
import 'veri.dart';

typedef WikiOlay = ({int? yil, String metin});

String _iki(int n) => n.toString().padLeft(2, '0');

Future<List<WikiOlay>> _internettenGetir(int ay, int gun) async {
  final yol = '${_iki(ay)}/${_iki(gun)}';
  final adresler = [
    'https://tr.wikipedia.org/api/rest_v1/feed/onthisday/events/$yol',
    'https://api.wikimedia.org/feed/v1/wikipedia/tr/onthisday/events/$yol',
  ];
  Object hata = 'Bağlantı kurulamadı';
  for (final a in adresler) {
    try {
      final y =
          await http.get(Uri.parse(a)).timeout(const Duration(seconds: 12));
      if (y.statusCode != 200) {
        hata = 'Sunucu yanıtı: ${y.statusCode}';
        continue;
      }
      final veri = jsonDecode(utf8.decode(y.bodyBytes));
      return [
        for (final e in veri['events'] as List)
          (yil: e['year'] as int?, metin: '${e['text']}'),
      ];
    } catch (e) {
      hata = e;
    }
  }
  throw hata;
}

// Testlerde sahte veri verebilmek için değiştirilebilir.
Future<List<WikiOlay>> Function(int ay, int gun) vikiGetir = _internettenGetir;

/// "15.03", "15/3/1915" ya da "15 Mart 1915" yazımını çözer.
({int gun, int ay, int? yil})? tarihCoz(String s) {
  final m = RegExp(r'^(\d{1,2})(?:\s*[./-]\s*|\s+)([^\s./-]+)(?:(?:\s*[./-]\s*|\s+)(\d{1,4}))?$')
      .firstMatch(s.trim());
  if (m == null) return null;
  final gun = int.parse(m[1]!);
  final ay = int.tryParse(m[2]!) ??
      aylar.indexWhere((a) => kucuk(a) == kucuk(m[2]!)) + 1;
  if (ay < 1 || ay > 12 || gun < 1) return null;
  if (DateTime(2024, ay, gun).month != ay) return null;
  return (gun: gun, ay: ay, yil: m[3] == null ? null : int.parse(m[3]!));
}

class VikiOlaylar extends StatefulWidget {
  const VikiOlaylar({super.key, required this.ay, required this.gun, this.yil});
  final int ay, gun;
  final int? yil;

  @override
  State<VikiOlaylar> createState() => _VikiOlaylarState();
}

class _VikiOlaylarState extends State<VikiOlaylar> {
  late Future<List<WikiOlay>> istek = vikiGetir(widget.ay, widget.gun);

  Widget not(String s) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(s, style: const TextStyle(color: Colors.white60)),
      );

  @override
  Widget build(BuildContext context) => FutureBuilder<List<WikiOlay>>(
        future: istek,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (s.hasError) {
            return Column(children: [
              not('Vikipedi’den olaylar alınamadı. İnternetini kontrol et.'),
              TextButton(
                onPressed: () => setState(() {
                  istek = vikiGetir(widget.ay, widget.gun);
                }),
                child: const Text('Tekrar dene'),
              ),
            ]);
          }
          final hepsi = s.data!;
          final secili = widget.yil == null
              ? hepsi
              : hepsi.where((o) => o.yil == widget.yil).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              baslikYazi('Vikipedi’den'),
              if (widget.yil != null && secili.isEmpty)
                not('${widget.yil} yılı için kayıt yok. Aynı günün diğer yılları:'),
              if (hepsi.isEmpty) not('Bu gün için kayıt bulunamadı.'),
              for (final o in secili.isEmpty ? hepsi : secili)
                satir(
                  baslik: '${o.yil ?? ''}',
                  alt: o.metin,
                  ikon: Icons.public,
                  renk: kVurgu,
                ),
              not('Kaynak: Vikipedi (CC BY-SA)'),
            ],
          );
        },
      );
}
