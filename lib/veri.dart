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

class Soru {
  const Soru(this.soru, this.dogru, this.yanlis1, this.yanlis2, this.yanlis3);
  final String soru, dogru, yanlis1, yanlis2, yanlis3;
  List<String> get secenekler => [dogru, yanlis1, yanlis2, yanlis3];
}

const sorular = [
  Soru('İstanbul’u fetheden padişah kimdir?', 'II. Mehmed', 'I. Selim', 'Orhan Gazi', 'I. Süleyman'),
  Soru('TBMM hangi şehirde açıldı?', 'Ankara', 'İstanbul', 'Sivas', 'Erzurum'),
  Soru('İstiklal Marşı’nın şairi kimdir?', 'Mehmet Akif Ersoy', 'Namık Kemal', 'Yahya Kemal', 'Ziya Gökalp'),
  Soru('Selimiye Camii hangi şehirdedir?', 'Edirne', 'Bursa', 'Konya', 'İstanbul'),
  Soru('Malazgirt’te zafer kazanan sultan kimdir?', 'Alp Arslan', 'Tuğrul Bey', 'Melikşah', 'II. Kılıç Arslan'),
  Soru('Yazıyı ilk kullanan uygarlıklardan biri hangisidir?', 'Sümerler', 'Romalılar', 'Vikingler', 'Aztekler'),
  Soru('Orhun Yazıtları hangi devletten kalmıştır?', 'Göktürkler', 'Selçuklular', 'Karahanlılar', 'Osmanlılar'),
  Soru('Seyahatname’nin yazarı kimdir?', 'Evliya Çelebi', 'Piri Reis', 'Katip Çelebi', 'Ali Kuşçu'),
  Soru('Kitab-ı Bahriye kime aittir?', 'Piri Reis', 'Barbaros Hayreddin', 'Evliya Çelebi', 'Mimar Sinan'),
  Soru('Cumhuriyet hangi yıl ilan edildi?', '1923', '1920', '1922', '1928'),
  Soru('Millî Mücadele için Atatürk 1919’da hangi şehre çıktı?', 'Samsun', 'Trabzon', 'İzmir', 'Sinop'),
  Soru('Troya antik kenti hangi ildedir?', 'Çanakkale', 'İzmir', 'Balıkesir', 'Muğla'),
  Soru('Zeugma mozaikleri hangi şehirde sergilenir?', 'Gaziantep', 'Hatay', 'Şanlıurfa', 'Adana'),
  Soru('Cebir üzerine eseriyle tanınan bilgin kimdir?', 'Harezmi', 'Farabi', 'İbn Haldun', 'Gazali'),
  Soru('Tıp Kanunu adlı eserin yazarı kimdir?', 'İbn Sina', 'Biruni', 'Razi', 'Farabi'),
  Soru('Orta Çağ’ın sonu olarak hangi olay kabul edilir?', 'İstanbul’un Fethi', 'Kavimler Göçü', 'Fransız İhtilali', 'Malazgirt Zaferi'),
];
