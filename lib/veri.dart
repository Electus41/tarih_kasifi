// Örnek içerik. Yayından önce bir tarih öğretmenine kontrol ettirin.
class Olay {
  const Olay(this.gun, this.ay, this.yil, this.baslik, this.metinler, this.yanlislar);
  final int gun, ay, yil;
  final String baslik;
  final List<String> metinler; // ilkokul, ortaokul, lise
  final List<int> yanlislar;
}

const kademeler = ['İlkokul', 'Ortaokul', 'Lise'];

const aylar = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz',
  'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'];

const olaylar = [
  Olay(27, 12, 1919, 'Atatürk Ankara’ya geldi', [
    'Atatürk Ankara’ya geldi. Halk onu sevinçle karşıladı.',
    'Mustafa Kemal ve Temsil Heyeti Ankara’da coşkuyla karşılandı.',
    'Ankara, ulaşım ve haberleşme imkânlarıyla Millî Mücadele’nin merkezi oldu.',
  ], [1915, 1923]),
  Olay(27, 12, 1936, 'Mehmet Akif Ersoy vefat etti', [
    'İstiklal Marşımızın şairi hayatını kaybetti.',
    'İstiklal Marşı’nın şairi Mehmet Akif İstanbul’da vefat etti.',
    'Akif, eserleriyle Millî Mücadele’nin düşünce dünyasında iz bıraktı.',
  ], [1921, 1945]),
  Olay(26, 12, 1925, 'Uluslararası takvim ve saat kabul edildi', [
    'Bugün kullandığımız takvime geçme kararı alındı.',
    'TBMM, miladi takvim ve 24 saatlik saat düzenine geçişi kanunlaştırdı.',
    'Takvim ve saat birliği, dünya ile resmî ve ticari işleri kolaylaştırdı.',
  ], [1920, 1934]),
  Olay(1, 11, 1928, 'Harf İnkılabı', [
    'Yeni Türk harfleri kabul edildi.',
    'TBMM, Latin esaslı Türk alfabesini kabul etti.',
    'Alfabe değişikliği okuma yazma seferberliğinin yolunu açtı.',
  ], [1923, 1934]),
  Olay(18, 3, 1915, 'Çanakkale Deniz Zaferi', [
    'Askerlerimiz Çanakkale Boğazı’nı korudu.',
    'İtilaf donanması Çanakkale Boğazı’nı geçemedi.',
    'Boğaz’ın geçilememesi savaşın seyrini ve Rusya’ya yardım yolunu etkiledi.',
  ], [1912, 1919]),
  Olay(12, 3, 1921, 'İstiklal Marşı kabul edildi', [
    'İstiklal Marşı millî marşımız oldu.',
    'Mehmet Akif’in şiiri TBMM’de millî marş olarak kabul edildi.',
    'Marş, savaş sürerken bağımsızlık kararlılığının simgesi oldu.',
  ], [1919, 1924]),
  Olay(23, 4, 1920, 'TBMM açıldı', [
    'Meclisimiz Ankara’da açıldı.',
    'Büyük Millet Meclisi Ankara’da ilk kez toplandı.',
    'Meclis, egemenliğin millete ait olduğu anlayışını hayata geçirdi.',
  ], [1919, 1923]),
  Olay(19, 5, 1919, 'Atatürk Samsun’a çıktı', [
    'Atatürk Samsun’a geldi.',
    'Mustafa Kemal’in Samsun’a çıkışıyla Millî Mücadele’de yeni dönem başladı.',
    'Bu adım, dağınık direnişin tek hedefte birleşmesinin başlangıcı sayılır.',
  ], [1918, 1920]),
  Olay(29, 5, 1453, 'İstanbul’un Fethi', [
    'Fatih Sultan Mehmet İstanbul’u aldı.',
    'Bu fetih sonrası II. Mehmed, Fatih unvanıyla anıldı.',
    'Fetih, Doğu Roma’nın sonunu getirdi ve Osmanlı’yı cihan devleti yaptı.',
  ], [1071, 1517]),
  Olay(26, 8, 1071, 'Malazgirt Zaferi', [
    'Alp Arslan Malazgirt’te zafer kazandı.',
    'Alp Arslan’ın zaferi Anadolu’nun kapılarını Türklere açtı.',
    'Zafer sonrası Anadolu’da Türk beylikleri kurulmaya başladı.',
  ], [1176, 1299]),
  Olay(30, 8, 1922, 'Büyük Zafer', [
    'Ordumuz büyük bir zafer kazandı.',
    'Başkomutanlık Meydan Muharebesi kazanıldı.',
    'Büyük Taarruz’un başarısı Mudanya ve Lozan’a giden yolu açtı.',
  ], [1921, 1923]),
  Olay(29, 10, 1923, 'Cumhuriyet ilan edildi', [
    'Ülkemizde Cumhuriyet kuruldu.',
    'Türkiye’nin yönetim biçimi cumhuriyet oldu.',
    'Cumhuriyetle devlet başkanlığı ve hükûmet sistemi netleşti.',
  ], [1920, 1938]),
  Olay(20, 7, 1969, 'İnsan Ay’a ayak bastı', [
    'Bir astronot ilk kez Ay’da yürüdü.',
    'Apollo 11 görevinde Neil Armstrong Ay’a ayak bastı.',
    'Uzay yarışının bu aşaması bilim ve teknolojiyi hızlandırdı.',
  ], [1957, 1981]),
];

class Kissa {
  const Kissa(this.baslik, this.tur, this.metin, this.ders);
  final String baslik, tur, metin, ders;
}

const kissalar = [
  Kissa('Akif ve ödül', 'Tarihî olay',
      'İstiklal Marşı için para ödülü vardı. Mehmet Akif şiirini millete armağan etti ve ödülü bir hayır kurumuna bağışladı.',
      'Bazı işlerin değeri parayla ölçülmez.'),
  Kissa('Edebali’nin nasihati', 'Rivayet',
      'Anlatıya göre Şeyh Edebali, Osman Gazi’ye yöneticinin sabırlı ve adil olmasını, insanı yaşatmasını öğütledi.',
      'Güçlü olan önce adil olmalıdır.'),
  Kissa('Karıncanın suyu', 'Rivayet',
      'Bir karınca, Hz. İbrahim’in ateşine su taşır. “Bununla ateş söner mi?” diyene, safının belli olmasını istediğini söyler.',
      'Küçük de olsa iyilikten yana ol.'),
  Kissa('Seyit Onbaşı', 'Tarihî kişi, anlatı',
      'Çanakkale’de Seyit Onbaşı’nın ağır bir top mermisini sırtlayıp topa yerleştirdiği anlatılır.',
      'Zor anda azim büyük fark yaratır.'),
];

const muzeler = {
  'Adana': 'Adana Müze Kompleksi',
  'Ankara': 'Anadolu Medeniyetleri Müzesi',
  'Antalya': 'Antalya Müzesi',
  'Bursa': 'Türk ve İslam Eserleri Müzesi',
  'Çanakkale': 'Troya Müzesi',
  'Edirne': 'Selimiye Vakıf Müzesi',
  'Erzurum': 'Erzurum Müzesi',
  'Eskişehir': 'Eti Arkeoloji Müzesi',
  'Gaziantep': 'Zeugma Mozaik Müzesi',
  'Hatay': 'Hatay Arkeoloji Müzesi',
  'İstanbul': 'Topkapı Sarayı Müzesi',
  'İzmir': 'İzmir Arkeoloji Müzesi',
  'Kayseri': 'Kayseri Arkeoloji Müzesi',
  'Kocaeli': 'Kocaeli Müzesi',
  'Konya': 'Mevlana Müzesi',
  'Samsun': 'Samsun Müzesi',
  'Sivas': 'Atatürk ve Kongre Müzesi',
  'Şanlıurfa': 'Şanlıurfa Arkeoloji Müzesi',
  'Trabzon': 'Trabzon Müzesi',
};

class Hikaye {
  const Hikaye(this.baslik, this.sahneler);
  final String baslik;
  final List<(String, String)> sahneler; // resim adı, metin
}

const hikayeler = [
  Hikaye('Fatih’in gemileri', [
    ('kale', 'Genç padişah İstanbul’u almak istiyordu.'),
    ('gemi', 'Haliç’in girişi zincirle kapalıydı.'),
    ('dag', 'Gemiler karadan yürütülerek Haliç’e indirildi.'),
    ('bayrak', '29 Mayıs 1453’te şehir fethedildi.'),
  ]),
  Hikaye('Meclis açılıyor', [
    ('yol', 'Temsilciler yurdun dört yanından yola çıktı.'),
    ('meclis', '23 Nisan 1920’de Ankara’da toplandılar.'),
    ('cocuk', 'Bu gün sonradan çocuklara armağan edildi.'),
  ]),
];

String kucuk(String s) =>
    s.replaceAll('I', 'ı').replaceAll('İ', 'i').toLowerCase();
