// İçerik yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
import 'olay_veri.dart';
export 'kisiler_veri.dart';
export 'olay_veri.dart';
const kademeler = ['İlkokul', 'Ortaokul', 'Lise'];

const aylar = [
  'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', //
  'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
];

const caglar = ['İlk Çağ', 'Orta Çağ', 'Yeni Çağ', 'Yakın Çağ'];

String kucuk(String s) =>
    s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();

String yilYaz(int yil) => yil < 0 ? 'MÖ ${-yil}' : '$yil';

class Olay {
  const Olay(this.yil, this.baslik, this.basit, this.detay,
      [this.gun, this.ay]);
  final int yil;
  final int? gun, ay;
  final String baslik, basit, detay;

  String metin(int kademe) => kademe == 0 ? basit : detay;

  String get tarih =>
      gun == null ? yilYaz(yil) : '$gun ${aylar[ay! - 1]} ${yilYaz(yil)}';

  int get cag => yil < 476
      ? 0
      : yil < 1453
          ? 1
          : yil < 1789
              ? 2
              : 3;
}

/// Verilen güne en yakın (bugün dâhil, ileriye doğru) olay.
Olay yaklasanOlay(DateTime t) {
  int uzaklik(Olay o) {
    var d = DateTime.utc(t.year, o.ay!, o.gun!)
        .difference(DateTime.utc(t.year, t.month, t.day))
        .inDays;
    return d < 0 ? d + 366 : d;
  }

  return olaylar
      .where((o) => o.gun != null)
      .reduce((a, b) => uzaklik(a) <= uzaklik(b) ? a : b);
}

const muzeler = <String, List<String>>{
  'Adana': ['Adana Müze Kompleksi'],
  'Adıyaman': ['Adıyaman Müzesi'],
  'Afyonkarahisar': ['Afyonkarahisar Müzesi'],
  'Aksaray': ['Aksaray Müzesi'],
  'Amasya': ['Amasya Müzesi'],
  'Ankara': [
    'Anadolu Medeniyetleri Müzesi',
    'Kurtuluş Savaşı Müzesi',
    'Etnografya Müzesi'
  ],
  'Antalya': ['Antalya Müzesi'],
  'Aydın': ['Aydın Arkeoloji Müzesi', 'Afrodisias Müzesi'],
  'Balıkesir': ['Kuvayımilliye Müzesi'],
  'Bitlis': ['Ahlat Müzesi'],
  'Burdur': ['Burdur Müzesi'],
  'Bursa': ['Türk ve İslam Eserleri Müzesi', 'Bursa Kent Müzesi'],
  'Çanakkale': ['Troya Müzesi'],
  'Çorum': ['Çorum Müzesi', 'Boğazköy Müzesi'],
  'Denizli': ['Hierapolis Arkeoloji Müzesi'],
  'Diyarbakır': ['Diyarbakır Müzesi'],
  'Edirne': ['Selimiye Vakıf Müzesi', 'II. Bayezid Külliyesi Sağlık Müzesi'],
  'Elazığ': ['Elazığ Arkeoloji ve Etnografya Müzesi'],
  'Erzurum': ['Erzurum Müzesi'],
  'Eskişehir': ['Eti Arkeoloji Müzesi'],
  'Gaziantep': ['Zeugma Mozaik Müzesi'],
  'Hatay': ['Hatay Arkeoloji Müzesi'],
  'İstanbul': [
    'Topkapı Sarayı Müzesi',
    'İstanbul Arkeoloji Müzeleri',
    'Türk ve İslam Eserleri Müzesi',
    'Dolmabahçe Sarayı'
  ],
  'İzmir': ['İzmir Arkeoloji Müzesi', 'Efes Müzesi'],
  'Karaman': ['Karaman Müzesi'],
  'Kars': ['Kars Müzesi'],
  'Kastamonu': ['Kastamonu Müzesi'],
  'Kayseri': ['Kayseri Arkeoloji Müzesi'],
  'Kırşehir': ['Kaman-Kalehöyük Arkeoloji Müzesi'],
  'Kocaeli': ['Kocaeli Müzesi'],
  'Konya': ['Mevlana Müzesi', 'Karatay Çini Eserleri Müzesi'],
  'Malatya': ['Malatya Arkeoloji Müzesi'],
  'Manisa': ['Manisa Müzesi'],
  'Mardin': ['Mardin Müzesi'],
  'Mersin': ['Mersin Müzesi'],
  'Muğla': ['Bodrum Sualtı Arkeoloji Müzesi'],
  'Nevşehir': ['Göreme Açık Hava Müzesi'],
  'Niğde': ['Niğde Müzesi'],
  'Samsun': ['Samsun Müzesi'],
  'Sinop': ['Sinop Müzesi'],
  'Sivas': ['Atatürk ve Kongre Müzesi', 'Sivas Arkeoloji Müzesi'],
  'Şanlıurfa': ['Şanlıurfa Arkeoloji Müzesi'],
  'Tokat': ['Tokat Müzesi'],
  'Trabzon': ['Trabzon Müzesi'],
  'Uşak': ['Uşak Arkeoloji Müzesi'],
  'Van': ['Van Müzesi'],
};
