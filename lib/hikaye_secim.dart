/// Hikâye ortasında sorulan tahminler: üçüncü ve beşinci sahnenin ardından.
/// Her kayıt: soru|doğru|yanlış|yanlış
const tahminSahneleri = [2, 4];

const hikayeTahminleri = <String, List<String>>{
  'Yazının doğuşu': [
    'Sümerler kile nasıl yazdı?|Ucu sivri kamışla bastırarak|Mürekkepli tüy kalemle|Matbaayla basarak',
    'Yazıyı kim öğreniyordu?|Tablet evine giden öğrenciler|Yalnızca askerler|Hiç kimse',
  ],
  'Kadeş’ten barışa': [
    'Kadeş önünde savaş nasıl sonuçlandı?|Kimse kesin üstünlük kuramadı|Bir taraf tamamen yok oldu|Savaş hiç yapılmadı',
    'İki devlet sonunda neyi seçti?|Antlaşma yapmayı|Sonsuza dek savaşmayı|Ülkelerini terk etmeyi',
  ],
  'Orhun’daki taşlar': [
    'Zor yılların ardından ne oldu?|Devlet yeniden toparlandı|Herkes göç edip dağıldı|Yazı yasaklandı',
    'Kül Tigin ölünce ne yapıldı?|Anısına yazıt dikildi|Adı unutturuldu|Bir kule yıkıldı',
  ],
  'Malazgirt sabahı': [
    'Savaştan önce sultan ne yaptı?|Askerlerine seslendi|Gizlice ülkeden ayrıldı|Ordusunu dağıttı',
    'Hilal taktiğinin sonunda ne oldu?|Rakip imparator esir düştü|Selçuklular geri döndü|Savaş yarıda kaldı',
  ],
  'Cezeri’nin makineleri': [
    'Cezeri makinelerinde en çok neyden yararlandı?|Suyun gücünden|Elektrikten|Buharlı trenden',
    'Cezeri buluşlarını ne yaptı?|Kitapta çizip anlattı|Herkesten sakladı|Denize attı',
  ],
  'Fatih’in gemileri': [
    'Haliç’in ağzında gemileri ne bekliyordu?|Kalın bir zincir|Büyük bir köprü|Donmuş deniz',
    'Kuşatma ne zaman sonuçlandı?|29 Mayıs 1453’te|23 Nisan 1920’de|1071’de',
  ],
  'Piri Reis’in haritası': [
    'Piri Reis haritasını nasıl hazırladı?|Eski haritaları birleştirerek|Uçaktan bakarak|Hiç kaynak kullanmadan',
    'Haritasını kime sundu?|Padişaha|Bir korsana|Bir tüccara',
  ],
  'Sinan’ın ustalığı': [
    'Mimarbaşı olunca önce neler yaptı?|Çıraklık ve kalfalık eserlerini|Yalnızca gemi|Hiçbir şey',
    '“Ustalık eserim” hangisi olacak?|Selimiye|Galata Kulesi|Ayasofya',
  ],
  'Evliya’nın rüyası': [
    'Evliya gezmeye nereden başladı?|Kendi şehri İstanbul’dan|Ay’dan|Kuzey Kutbu’ndan',
    'Gördüklerini nerede topladı?|Seyahatname’de|Bir şarkıda|Bir haritasız defterde yalnız sayılarla',
  ],
  'Hezarfen’in kanatları': [
    'Kanatlardan sonra sıra neye geldi?|Büyük atlayışa|Denize dalmaya|Ata binmeye',
    'Bu hikâye için hangisi doğru?|Anlatı olduğu için sorgulanmalı|Fotoğrafı vardır|Videoya çekilmiştir',
  ],
  'Çanakkale geçilmez': [
    '18 Mart’ta ne oldu?|Donanma boğazı geçemedi|Donanma İstanbul’a ulaştı|Deniz kurudu',
    'Siperlerden sonra hikâye neyi anlatıyor?|Düşmana bile gösterilen merhameti|Bir futbol maçını|Bir düğünü',
  ],
  'Samsun’a doğru': [
    '19 Mayıs’ta vapur nereye vardı?|Samsun’a|İzmir’e|Antalya’ya',
    'Samsun’dan sonra yol nereye uzandı?|Kongrelere ve Ankara’ya|Avrupa turuna|Sahilde tatile',
  ],
  'Meclis açılıyor': [
    'Meclis ne zaman açıldı?|23 Nisan 1920|29 Mayıs 1453|18 Mart 1915',
    'Meclis’te egemenlik kime aitti?|Millete|Tek bir kişiye|Yabancı devletlere',
  ],
  'Aya ilk adım': [
    'Aya gitmek kaç kişinin işiydi?|Binlerce kişinin ortak işi|Tek bir kişinin|Yalnızca üç kişinin',
    'Ay’a inince astronotlar ne yaptı?|Yürüyüp örnek topladı|Ev kurup yerleşti|Ağaç dikti',
  ],
  'İbn Sina’nın merakı': [
    'İbn Sina’nın hayatı sonra nasıl sürdü?|Şehir şehir dolaşarak|Hiç evinden çıkmadan|Denizci olarak',
    'Tıp Kanunu sonra ne oldu?|Başka dillere çevrilip okutuldu|Kayboldu|Yasaklanıp unutuldu',
  ],
  'İpek Yolu’nda bir kervan': [
    'Yolcular geceyi nerede geçirirdi?|Kervansarayda|Uçakta|Tren garında',
    'Yollarda mallardan başka ne taşınırdı?|Bilgiler ve buluşlar|Hiçbir şey|Yalnızca taş',
  ],
};
