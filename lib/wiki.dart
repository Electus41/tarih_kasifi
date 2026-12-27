import 'dart:convert';
import 'package:http/http.dart' as http;
import 'veri.dart';

typedef WikiOlay = ({int? yil, String metin});

enum Tur {
  olaylar('events', 'Olaylar'),
  dogumlar('births', 'Doğanlar'),
  vefatlar('deaths', 'Vefatlar');

  const Tur(this.yol, this.ad);
  final String yol, ad;
}

String _iki(int n) => n.toString().padLeft(2, '0');

Future<List<WikiOlay>> _internettenGetir(int ay, int gun, Tur tur) async {
  final yol = '${tur.yol}/${_iki(ay)}/${_iki(gun)}';
  final adresler = [
    'https://tr.wikipedia.org/api/rest_v1/feed/onthisday/$yol',
    'https://api.wikimedia.org/feed/v1/wikipedia/tr/onthisday/$yol',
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
        for (final e in veri[tur.yol] as List)
          (yil: e['year'] as int?, metin: '${e['text']}'),
      ];
    } catch (e) {
      hata = e;
    }
  }
  throw hata;
}

// Testlerde sahte veri verebilmek için değiştirilebilir.
Future<List<WikiOlay>> Function(int ay, int gun, Tur tur) vikiGetir =
    _internettenGetir;

/// "15.03", "15/3/1915" ya da "15 Mart 1915" yazımını çözer.
({int gun, int ay, int? yil})? tarihCoz(String s) {
  final m = RegExp(
          r'^(\d{1,2})(?:\s*[./-]\s*|\s+)([^\s./-]+)(?:(?:\s*[./-]\s*|\s+)(\d{1,4}))?$')
      .firstMatch(s.trim());
  if (m == null) return null;
  final gun = int.parse(m[1]!);
  final ay = int.tryParse(m[2]!) ??
      aylar.indexWhere((a) => kucuk(a) == kucuk(m[2]!)) + 1;
  if (ay < 1 || ay > 12 || gun < 1) return null;
  if (DateTime(2024, ay, gun).month != ay) return null;
  return (gun: gun, ay: ay, yil: m[3] == null ? null : int.parse(m[3]!));
}

// Öğrencilere uygun olmayan olay anlatımlarını ayıklayan sözcük kökleri.
final _sakincali = RegExp(
    'saldır|terör|bomba|patlama|katliam|soykırım|suikast|intihar|idam|infaz|'
    'işkence|tecavüz|cinsel|porno|uyuşturucu|cinayet|katil|öldür|öldü|'
    'yaşamını yitir|hayatını kaybet|yaralan|rehine|kaçırıl');

/// Sözcük tabanlı basit süzgeç; her uygunsuz kaydı yakalayacağı garanti değildir.
bool uygunMu(String metin) => !_sakincali.hasMatch(kucuk(metin));
