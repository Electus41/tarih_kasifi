// İçerik yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
export 'kisiler_veri.dart';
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

// Eskiden yeniye sıralıdır.
const olaylar = [
  Olay(-3200, 'Yazının icadı', 'İnsanlar yazı yazmaya başladı.',
      'Sümerlerin yaklaşık bu yıllarda geliştirdiği çivi yazısı tarihî çağları başlattı.'),
  Olay(-1259, 'Kadeş Antlaşması', 'İki büyük devlet barış yaptı.',
      'Hititlerle Mısır arasındaki antlaşma, bilinen en eski yazılı barış antlaşmalarındandır.'),
  Olay(-776, 'İlk Olimpiyat Oyunları', 'İlk olimpiyatlar yapıldı.',
      'Antik Yunan’da Olympia’da düzenlenen oyunlar geleneksel olarak bu yılla başlatılır.'),
  Olay(-209, 'Mete Han tahta çıktı', 'Mete Han Hunların başına geçti.',
      'Mete Han döneminde Asya Hun Devleti en güçlü çağlarından birini yaşadı.'),
  Olay(375, 'Kavimler Göçü', 'Pek çok topluluk yer değiştirdi.',
      'Hunların batıya ilerlemesiyle başlayan göçler Avrupa’nın yapısını değiştirdi.'),
  Olay(476, 'Batı Roma yıkıldı', 'Büyük Roma’nın batısı sona erdi.',
      'Batı Roma İmparatorluğu’nun sona ermesi İlk Çağ’ın sonu kabul edilir.',
      4, 9),
  Olay(552, 'Göktürk Devleti kuruldu', 'Göktürkler devlet kurdu.',
      'Bumin Kağan’ın kurduğu devlet, Türk adını taşıyan ilk büyük devlettir.'),
  Olay(622, 'Hicret', 'Hz. Muhammed Medine’ye göç etti.',
      'Mekke’den Medine’ye hicret, Hicri takvimin başlangıcı kabul edildi.'),
  Olay(751, 'Talas Savaşı', 'Talas yakınında büyük bir savaş oldu.',
      'Abbasilerle Çin arasındaki savaş, kâğıt yapımının batıya yayılmasıyla anılır.'),
  Olay(1040, 'Dandanakan Zaferi', 'Selçuklular büyük zafer kazandı.',
      'Gaznelilere karşı kazanılan zafer Büyük Selçuklu Devleti’nin yolunu açtı.',
      23, 5),
  Olay(1071, 'Malazgirt Zaferi', 'Alp Arslan Malazgirt’te zafer kazandı.',
      'Alp Arslan’ın zaferi Anadolu’nun kapılarını Türklere açtı.', 26, 8),
  Olay(1176, 'Miryokefalon Zaferi', 'Anadolu Selçukluları savaşı kazandı.',
      'II. Kılıç Arslan’ın zaferi Anadolu’daki Türk varlığını pekiştirdi.',
      17, 9),
  Olay(1299, 'Osmanlı’nın kuruluşu', 'Osman Gazi devletinin temelini attı.',
      'Geleneksel olarak 1299, Osmanlı Beyliği’nin kuruluş yılı kabul edilir.'),
  Olay(1402, 'Ankara Savaşı', 'Yıldırım Bayezid ile Timur savaştı.',
      'Timur’a yenilgi, Osmanlı’da Fetret Devri’ni başlattı.', 28, 7),
  Olay(1453, 'İstanbul’un Fethi', 'Fatih Sultan Mehmet İstanbul’u aldı.',
      'Fetih Doğu Roma’nın sonunu getirdi; II. Mehmed, Fatih unvanıyla anıldı.',
      29, 5),
  Olay(1492, 'Kolomb Amerika’ya ulaştı', 'Kolomb yeni bir kıtaya vardı.',
      'Bu yolculuk Avrupa ile Amerika arasında kalıcı bağlantıyı başlattı.',
      12, 10),
  Olay(1517, 'Ridaniye Zaferi', 'Yavuz Sultan Selim Mısır’da zafer kazandı.',
      'Zafer sonrası Memlük Devleti yıkıldı, Mısır Osmanlı’ya katıldı.', 22, 1),
  Olay(1526, 'Mohaç Zaferi', 'Kanuni kısa sürede savaşı kazandı.',
      'Mohaç Meydan Muharebesi Macaristan’da Osmanlı üstünlüğünü sağladı.',
      29, 8),
  Olay(1699, 'Karlofça Antlaşması', 'Osmanlı bir barış antlaşması imzaladı.',
      'Osmanlı’nın batıda ilk büyük toprak kayıplarını kabul ettiği antlaşmadır.',
      26, 1),
  Olay(1789, 'Fransız İhtilali', 'Fransa’da halk yönetime karşı çıktı.',
      'Bastille baskını ile simgelenen ihtilal özgürlük ve eşitlik fikrini yaydı.',
      14, 7),
  Olay(1839, 'Tanzimat Fermanı', 'Osmanlı’da yenilik fermanı okundu.',
      'Gülhane’de okunan ferman can, mal ve namus güvenliğini vurguladı.', 3, 11),
  Olay(1876, 'Birinci Meşrutiyet', 'İlk anayasa ilan edildi.',
      'Kanun-ı Esasi ilan edildi ve ardından ilk Osmanlı meclisi açıldı.',
      23, 12),
  Olay(1915, 'Çanakkale Deniz Zaferi', 'Askerlerimiz Çanakkale Boğazı’nı korudu.',
      'İtilaf donanması Çanakkale Boğazı’nı geçemedi.', 18, 3),
  Olay(1919, 'Atatürk Samsun’a çıktı', 'Atatürk Samsun’a geldi.',
      'Mustafa Kemal’in Samsun’a çıkışıyla Millî Mücadele’de yeni dönem başladı.',
      19, 5),
  Olay(1919, 'Erzurum Kongresi', 'Erzurum’da önemli bir toplantı yapıldı.',
      'Kongrede millî sınırlar içinde vatanın bölünmez bütün olduğu vurgulandı.',
      23, 7),
  Olay(1919, 'Sivas Kongresi', 'Sivas’ta yurdun temsilcileri toplandı.',
      'Direniş cemiyetleri tek çatı altında birleştirildi.', 4, 9),
  Olay(1919, 'Atatürk Ankara’ya geldi', 'Ankara halkı onu sevinçle karşıladı.',
      'Mustafa Kemal ve Temsil Heyeti Ankara’da coşkuyla karşılandı.', 27, 12),
  Olay(1920, 'TBMM açıldı', 'Meclisimiz Ankara’da açıldı.',
      'Büyük Millet Meclisi Ankara’da ilk kez toplandı.', 23, 4),
  Olay(1921, 'İstiklal Marşı kabul edildi', 'İstiklal Marşı millî marşımız oldu.',
      'Mehmet Akif’in şiiri TBMM’de millî marş olarak kabul edildi.', 12, 3),
  Olay(1921, 'Sakarya Zaferi', 'Ordumuz Sakarya’da zafer kazandı.',
      'Sakarya Meydan Muharebesi sonrası Mustafa Kemal’e Gazi unvanı verildi.',
      13, 9),
  Olay(1922, 'Büyük Zafer', 'Ordumuz büyük bir zafer kazandı.',
      'Başkomutanlık Meydan Muharebesi kazanıldı.', 30, 8),
  Olay(1923, 'Lozan Antlaşması', 'Barış antlaşması imzalandı.',
      'Lozan ile yeni Türk devletinin bağımsızlığı uluslararası alanda tanındı.',
      24, 7),
  Olay(1923, 'Cumhuriyet ilan edildi', 'Ülkemizde Cumhuriyet kuruldu.',
      'Türkiye’nin yönetim biçimi cumhuriyet oldu.', 29, 10),
  Olay(1925, 'Uluslararası takvim kabul edildi', 'Bugünkü takvime geçme kararı alındı.',
      'TBMM, miladi takvim ve 24 saatlik saat düzenine geçişi kanunlaştırdı.',
      26, 12),
  Olay(1928, 'Harf İnkılabı', 'Yeni Türk harfleri kabul edildi.',
      'TBMM, Latin esaslı Türk alfabesini kabul etti.', 1, 11),
  Olay(1934, 'Kadınlara milletvekili seçilme hakkı', 'Kadınlar da seçilebilir oldu.',
      'Kadınlar milletvekili seçme ve seçilme hakkı kazandı.', 5, 12),
  Olay(1936, 'Mehmet Akif Ersoy vefat etti', 'İstiklal Marşımızın şairi hayatını kaybetti.',
      'İstiklal Marşı’nın şairi Mehmet Akif İstanbul’da vefat etti.', 27, 12),
  Olay(1938, 'Atatürk’ün vefatı', 'Atatürk’ü kaybettik.',
      'Mustafa Kemal Atatürk İstanbul’da Dolmabahçe Sarayı’nda vefat etti.',
      10, 11),
  Olay(1969, 'İnsan Ay’a ayak bastı', 'Bir astronot ilk kez Ay’da yürüdü.',
      'Apollo 11 görevinde Neil Armstrong Ay’a ayak bastı.', 20, 7),
  Olay(1989, 'Berlin Duvarı yıkıldı', 'Bir şehri ikiye bölen duvar açıldı.',
      'Duvarın açılması Soğuk Savaş’ın sona erişinin simgesi oldu.', 9, 11),
];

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
  Kissa('Göle maya çalmak', 'Fıkra',
      'Nasreddin Hoca göle yoğurt mayası çalar. Gülenlere “Ya tutarsa!” der.',
      'Umudunu ve merakını kaybetme.'),
  Kissa('Sabır taşı yontulurken', 'Rivayet',
      'Üç taş ustasına ne yaptıkları sorulur. Biri “Taş kırıyorum”, biri “Para kazanıyorum”, üçüncüsü “Bir şehri güzelleştiriyorum” der.',
      'Yaptığın işin anlamını gör.'),
];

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
  Hikaye('Yazının yolculuğu', [
    ('tablet', 'Sümerler kil tabletlere işaretler çizdi.'),
    ('kalem', 'İşaretler zamanla çivi yazısına dönüştü.'),
    ('kitap', 'Yazı sayesinde bilgi kuşaktan kuşağa aktarıldı.'),
  ]),
  Hikaye('Sinan’ın ustalığı', [
    ('kale', 'Sinan genç yaşta köprüler ve yapılar gördü.'),
    ('cami', 'İstanbul’da Süleymaniye’yi yükseltti.'),
    ('yildiz', 'Edirne’deki Selimiye’ye “ustalık eserim” dedi.'),
  ]),
];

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
