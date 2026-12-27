import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'veri.dart';

const iller = [
  'Adana', 'Adıyaman', 'Afyonkarahisar', 'Ağrı', 'Aksaray', 'Amasya', //
  'Ankara', 'Antalya', 'Ardahan', 'Artvin', 'Aydın', 'Balıkesir', 'Bartın',
  'Batman', 'Bayburt', 'Bilecik', 'Bingöl', 'Bitlis', 'Bolu', 'Burdur',
  'Bursa', 'Çanakkale', 'Çankırı', 'Çorum', 'Denizli', 'Diyarbakır', 'Düzce',
  'Edirne', 'Elazığ', 'Erzincan', 'Erzurum', 'Eskişehir', 'Gaziantep',
  'Giresun', 'Gümüşhane', 'Hakkâri', 'Hatay', 'Iğdır', 'Isparta', 'İstanbul',
  'İzmir', 'Kahramanmaraş', 'Karabük', 'Karaman', 'Kars', 'Kastamonu',
  'Kayseri', 'Kırıkkale', 'Kırklareli', 'Kırşehir', 'Kilis', 'Kocaeli',
  'Konya', 'Kütahya', 'Malatya', 'Manisa', 'Mardin', 'Mersin', 'Muğla', 'Muş',
  'Nevşehir', 'Niğde', 'Ordu', 'Osmaniye', 'Rize', 'Sakarya', 'Samsun',
  'Siirt', 'Sinop', 'Sivas', 'Şanlıurfa', 'Şırnak', 'Tekirdağ', 'Tokat',
  'Trabzon', 'Tunceli', 'Uşak', 'Van', 'Yalova', 'Yozgat', 'Zonguldak',
];

/// [konum] haritada aranacak metin ya da "enlem,boylam".
typedef Muze = ({String ad, String konum});

/// OpenStreetMap yanıtını ada göre sıralı, tekrarsız listeye çevirir.
List<Muze> muzeleriCoz(Map<String, dynamic> veri) {
  final sonuc = <String, Muze>{};
  for (final e in veri['elements'] as List) {
    final etiket = e['tags'] as Map? ?? {};
    final ad = (etiket['name:tr'] ?? etiket['name']) as String?;
    if (ad == null) continue;
    final yer = (e['center'] ?? e) as Map;
    sonuc[kucuk(ad)] = (ad: ad, konum: '${yer['lat']},${yer['lon']}');
  }
  return sonuc.values.toList()
    ..sort((a, b) => kucuk(a.ad).compareTo(kucuk(b.ad)));
}

Future<List<Muze>> _internettenGetir(String il) async {
  // OpenStreetMap'te Hakkâri şapkasız ya da şapkalı yazılmış olabilir.
  final ad = il == 'Hakkâri' ? '^Hakk[aâ]ri\$' : '^$il\$';
  final sorgu = '[out:json][timeout:25];'
      'area["boundary"="administrative"]["admin_level"="4"]["name"~"$ad"]->.a;'
      'nwr["tourism"="museum"](area.a);out center tags;';
  Object hata = 'Bağlantı kurulamadı';
  for (final sunucu in ['overpass-api.de', 'overpass.kumi.systems']) {
    try {
      final y = await http.get(
        Uri.https(sunucu, '/api/interpreter', {'data': sorgu}),
        // Tarayıcı bu başlığı kendisi gönderir.
        headers: kIsWeb ? null : {'User-Agent': 'TarihKasifi/0.3'},
      ).timeout(const Duration(seconds: 30));
      if (y.statusCode != 200) {
        hata = 'Sunucu yanıtı: ${y.statusCode}';
        continue;
      }
      return muzeleriCoz(jsonDecode(utf8.decode(y.bodyBytes)));
    } catch (e) {
      hata = e;
    }
  }
  throw hata;
}

// Testlerde sahte veri verebilmek için değiştirilebilir.
Future<List<Muze>> Function(String il) muzeGetir = _internettenGetir;
