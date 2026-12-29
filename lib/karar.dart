import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';

/// Her adımda ilk seçenek tarihte verilen karardır; ekranda karıştırılır.
typedef Adim = ({String durum, List<String> secenekler, String gercek});
typedef Senaryo = ({String ad, String kim, IconData ikon, List<Adim> adimlar});

Adim _a(String durum, List<String> secenekler, String gercek) =>
    (durum: durum, secenekler: secenekler, gercek: gercek);

/// Bir bölümde kullanılabilecek joker sayısı.
const jokerHakki = 3;

/// İçerik yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
final senaryolar = <Senaryo>[
  (ad: 'İstanbul kuşatması', kim: 'Sen Fatih’sin, yıl 1453', ikon: Icons.castle, adimlar: [
    _a('Kuşatmadan önce Boğaz’dan gelecek yardımı kesmek istiyorsun.',
        ['Rumeli Hisarı’nı yaptırırım', 'Boğaz’ı zincirle kapatırım', 'Yalnızca gemi bekletirim'],
        'Fatih 1452’de Rumeli Hisarı’nı yaptırdı; Boğaz geçişi denetim altına alındı.'),
    _a('Şehrin surları yüzyıllardır aşılamamış.',
        ['Büyük toplar döktürürüm', 'Yalnızca merdivenle saldırırım', 'Surların yıkılmasını beklerim'],
        'O güne kadar görülmemiş büyüklükte toplar döktürüldü ve surlarda gedikler açıldı.'),
    _a('Haliç’in ağzı kalın bir zincirle kapalı. Donanman içeri giremiyor.',
        ['Gemileri karadan yürütürüm', 'Zinciri gemilerle zorlarım', 'Haliç’i unuturum'],
        'Fatih gemileri karadan Haliç’e indirdi. Savunma ikiye bölünmek zorunda kaldı.'),
    _a('Kuşatma uzadı. Bazı devlet adamları geri dönelim diyor.',
        ['Kuşatmayı sürdürürüm', 'Geri dönüp seneye gelirim', 'Vergi alıp ayrılırım'],
        'Fatih kuşatmayı sürdürdü ve 29 Mayıs 1453’te şehir alındı.'),
    _a('Şehir alındı. Halkın inancı ve kurumları ne olacak?',
        ['Patrikhanenin sürmesine izin veririm', 'Bütün kiliseleri kapatırım', 'Şehri boşaltırım'],
        'Fatih Rum Ortodoks Patrikhanesi’nin sürmesine izin verdi.'),
    _a('Nüfusu azalmış şehri nasıl canlandırırsın?',
        ['Farklı yerlerden insanları yerleştiririm', 'Yalnızca askerleri bırakırım', 'Başkenti Bursa’ya taşırım'],
        'Farklı bölgelerden insanlar getirildi, yapılar onarıldı; İstanbul başkent oldu.'),
    _a('Toplar surlarda gedik açtı ama savunucular geceleri onarıyor.',
        ['Saldırıyı dalga dalga sürdürürüm', 'Bir yıl beklerim', 'Topları geri gönderirim'],
        'Son saldırı birbirini izleyen dalgalarla yapıldı.'),
    _a('Şehrin en büyük yapısı Ayasofya için ne yaparsın?',
        ['Korur, camiye çeviririm', 'Yıktırırım', 'Boş bırakırım'],
        'Ayasofya korunarak camiye çevrildi.'),
  ]),
  (ad: 'Malazgirt sabahı', kim: 'Sen Alp Arslan’sın, yıl 1071', ikon: Icons.shield, adimlar: [
    _a('Mısır yönüne sefere çıkmışken Bizans ordusunun doğuya yürüdüğünü öğrendin.',
        ['Geri dönüp onu karşılarım', 'Seferime devam ederim', 'Saraya çekilirim'],
        'Alp Arslan seferini bırakıp Bizans ordusunu karşılamak için döndü.'),
    _a('Bizans İmparatoru büyük bir orduyla yaklaşıyor.',
        ['Önce barış teklif ederim', 'Gece habersiz geri çekilirim', 'Konuşmadan saldırırım'],
        'Alp Arslan elçi gönderip barış önerdi. İmparator teklifi geri çevirdi.'),
    _a('Savaştan önce askerlerine nasıl görünürsün?',
        ['Beyaz giyinip onlarla savaşacağımı söylerim', 'Uzaktaki bir tepeden izlerim', 'Komutayı başkasına bırakırım'],
        'Anlatıya göre beyaz giyindi ve ölürse bunun kefeni olacağını söyledi.'),
    _a('Karşındaki ordu seninkinden kalabalık.',
        ['Geri çekiliyor gibi yapıp kuşatırım', 'Ortadan dümdüz hücum ederim', 'Bir kalede beklerim'],
        'Selçuklu atlıları geri çekiliyor gibi yaptı, sonra yanlardan kuşattı.'),
    _a('İmparator esir düştü. Ona ne yaparsın?',
        ['Saygı gösterip antlaşmayla bırakırım', 'Ömür boyu hapsederim', 'Onu cezalandırırım'],
        'Alp Arslan esir imparatora saygılı davrandı ve bir antlaşma sonrası serbest bıraktı.'),
    _a('Zaferden sonra Anadolu için ne istersin?',
        ['Beylerim Anadolu’ya yerleşsin', 'Sınırda bir duvar örülsün', 'Kimse batıya geçmesin'],
        'Türkmen beyleri Anadolu’ya yayıldı ve yeni beylikler kuruldu.'),
    _a('Uzun bir seferde ordunun erzağını düşünmelisin.',
        ['Hızlı ve hafif hareket ederim', 'Ağır yüklerle yavaş giderim', 'Erzak almadan yola çıkarım'],
        'Selçuklu ordusunun gücü hızlı atlı birliklerindeydi.'),
    _a('Devleti yönetirken yanında güçlü bir vezir istiyorsun.',
        ['Nizamülmülk’ü görevlendiririm', 'Veziri kaldırırım', 'Her işi tek başıma yaparım'],
        'Alp Arslan’ın veziri Nizamülmülk’tü.'),
  ]),
  (ad: 'Bozkırın töresi', kim: 'Sen Bilge Kağan’sın', ikon: Icons.landscape, adimlar: [
    _a('Tahta çıktığında halk yorgun ve yoksul.',
        ['Halkı doyurup giydirmeye çalışırım', 'Hazineyi saraya saklarım', 'Büyük şölenlerle oyalarım'],
        'Yazıtlarda aç milleti doyurduğunu, çıplak milleti giydirdiğini anlatır.'),
    _a('Devleti yönetirken yanında kimler olsun?',
        ['Kardeşim Kül Tigin ve Tonyukuk', 'Yalnızca yabancı danışmanlar', 'Hiç kimse'],
        'Kardeşi Kül Tigin ordunun, Tonyukuk ise deneyimiyle yönetimin güçlü desteği oldu.'),
    _a('Komşu devlet tatlı sözler ve hediyelerle boyları kendine çekiyor.',
        ['Milletimi uyarır, birliği korurum', 'Hediyeler karşılığı bağlanırım', 'Olanları görmezden gelirim'],
        'Yazıtlarda milletini tatlı sözlere ve yumuşak hediyelere aldanmaması için uyardı.'),
    _a('Bir şehir kurup surlarla çevirmek istiyorsun. Tonyukuk karşı çıkıyor.',
        ['Vezirimi dinler, vazgeçerim', 'Kimseyi dinlemeden surları yaptırırım', 'Veziri görevden alırım'],
        'Tonyukuk gücün hareketli olmaktan geldiğini söyledi; Bilge Kağan onun öğüdüne uydu.'),
    _a('Kardeşin Kül Tigin hayatını kaybetti.',
        ['Onun adına yazıtlı bir anıt diktiririm', 'Adını anmayı yasaklarım', 'Sessizce geçiştiririm'],
        '732’de Kül Tigin Yazıtı dikildi; büyük bir yas töreni yapıldı.'),
    _a('Sözlerin gelecek kuşaklara nasıl ulaşsın?',
        ['Taşlara Türkçe kazıtırım', 'Yalnızca ağızdan anlatılsın', 'Yabancı bir dilde yazdırırım'],
        'Orhun Yazıtları Göktürk harfleriyle Türkçe yazıldı ve bugüne ulaştı.'),
    _a('Komşularla sürekli savaş halkı yoruyor.',
        ['Gerektiğinde barış da yaparım', 'Hiç durmadan savaşırım', 'Ordumu dağıtırım'],
        'Bilge Kağan döneminde Çin ile barış ve ticaret ilişkileri de kuruldu.'),
    _a('Gençlere nasıl bir öğüt bırakırsın?',
        ['Birliğinizi ve törenizi koruyun', 'Herkes kendi yoluna gitsin', 'Geçmişi unutun'],
        'Yazıtlar birlik ve töreye bağlılık çağrısı yapar.'),
  ]),
  (ad: 'Toprak pazarlığı', kim: 'Sen Mete Han’sın', ikon: Icons.terrain, adimlar: [
    _a('Güçlü komşun Tunghular en değerli atını istiyor. Savaşa henüz hazır değilsin.',
        ['Atı verir, hazırlanırım', 'Hemen savaş açarım', 'Elçiyi kovarım'],
        'Anlatıya göre Mete atı verdi ve zaman kazandı.'),
    _a('Bu kez sınırdaki boş bir toprak parçasını istiyorlar.',
        ['Toprak devletindir, vermem', 'Boş yer zaten, veririm', 'Yarısını satarım'],
        'Mete “toprak devletin temelidir” diyerek karşı çıktı ve Tunghuları yendi.'),
    _a('Ordun dağınık boylardan oluşuyor.',
        ['Onlu sisteme göre düzenlerim', 'Herkes bildiği gibi savaşsın', 'Paralı asker toplarım'],
        'Ordunun onluk birliklere ayrılması geleneksel olarak Mete Han’a dayandırılır.'),
    _a('M.Ö. 200: Çin imparatoru büyük orduyla üzerine geliyor.',
        ['Geri çekiliyor gibi yapıp kuşatırım', 'Açık ovada karşıdan hücum ederim', 'Bütün yurdu bırakıp giderim'],
        'Mete geri çekilerek imparatoru öncü birliklerle ileri çekti ve Baideng’de kuşattı.'),
    _a('İmparator kuşatma altında. Ne yaparsın?',
        ['Antlaşma yapıp gitmesine izin veririm', 'Çin’in tamamını yönetmeye kalkarım', 'Hiçbir şey istemeden dönerim'],
        'Kuşatma kaldırıldı; ardından Çin her yıl ipek ve yiyecek göndermeyi kabul etti.'),
    _a('Devletini zenginleştirmek için neye önem verirsin?',
        ['İpek Yolu’nun denetimine', 'Yolları kapatmaya', 'Ticareti yasaklamaya'],
        'Hunlar İpek Yolu’nun önemli bölümlerinde etkili oldu.'),
    _a('Devletin batısındaki güçlü komşu Yüeçiler yolları tutuyor.',
        ['Seferle üstünlük kurarım', 'Yolları onlara bırakırım', 'Görmezden gelirim'],
        'Hunlar Yüeçilere üstünlük sağladı ve batıya doğru güçlendi.'),
    _a('Senden sonra devlet ayakta kalsın istiyorsun.',
        ['Düzenli bir yönetim ve ordu bırakırım', 'Hiç hazırlık yapmam', 'Devleti dağıtırım'],
        'Kurduğu düzen ondan sonra da uzun süre sürdü.'),
  ]),
  (ad: 'Cihan padişahı', kim: 'Sen Kanuni’sin', ikon: Icons.account_balance, adimlar: [
    _a('1521: Orta Avrupa yolunu tutan güçlü bir kale var.',
        ['Belgrad’ı alırım', 'Kaleyi görmezden gelirim', 'Doğrudan Roma’ya yürürüm'],
        'İlk büyük seferinde Belgrad alındı.'),
    _a('1522: Rodos şövalyeleri deniz yolunu tehdit ediyor. Kuşatma sonunda teslim olmak istiyorlar.',
        ['Adadan ayrılmalarına izin veririm', 'Hepsini esir alırım', 'Kuşatmayı bırakırım'],
        'Şövalyelerin adadan ayrılmasına izin verildi.'),
    _a('Fransa Kralı esir düşmüş, senden yardım istiyor.',
        ['Mektupla moral verip destek olurum', 'Mektubu cevapsız bırakırım', 'Fransa’ya savaş açarım'],
        'Kanuni krala moral veren bir mektup gönderdi.'),
    _a('1526, Mohaç: Ağır zırhlı süvariler hücuma kalkıyor.',
        ['Saflarımı açıp topların önüne çekerim', 'Atlılarımla karşıdan çarpışırım', 'Savaşı ertelerim'],
        'Osmanlı safları açıldı, saldıran süvariler top ateşiyle karşılandı.'),
    _a('Geniş ülkede herkes aynı kurallara nasıl uysun?',
        ['Kanunları düzenletirim', 'Her vali keyfine göre yönetsin', 'Yazılı kural istemem'],
        'Kanunnameler düzenlendi; bu yüzden “Kanuni” diye anıldı.'),
    _a('1538: Baş mimarlık için birini seçeceksin.',
        ['Sinan’ı atarım', 'Bu görevi kaldırırım', 'Yalnızca yabancı usta ararım'],
        'Mimar Sinan 1538’de baş mimar oldu.'),
    _a('Şiir yazmayı seviyorsun.',
        ['Takma adla şiirler yazarım', 'Şiiri yasaklarım', 'Yalnızca başkalarına yazdırırım'],
        'Kanuni “Muhibbi” adıyla pek çok şiir yazdı.'),
    _a('Akdeniz’de güçlü bir donanma gerekiyor.',
        ['Barbaros Hayreddin’i kaptan-ı derya yaparım', 'Gemileri satarım', 'Denizle ilgilenmem'],
        'Barbaros 1534 dolaylarında donanmanın başına getirildi; 1538’de Preveze kazanıldı.'),
  ]),
  (ad: 'Ustalık yolu', kim: 'Sen Mimar Sinan’sın', ikon: Icons.architecture, adimlar: [
    _a('Orduyla seferlere katılıyorsun. Gördüğün yapılarla ne yaparsın?',
        ['İnceler, öğrenirim', 'Bakmadan geçerim', 'Hepsinin aynısını yaparım'],
        'Seferlerde gördüğü yapılar ve köprü işleri deneyimini artırdı.'),
    _a('İstanbul’un suya ihtiyacı var; yolda derin bir vadi bulunuyor.',
        ['Vadiye su kemeri kurarım', 'Suyu fıçılarla taşıtırım', 'Vadiyi doldururum'],
        'Mağlova Su Kemeri, Sinan’ın en beğenilen su yapılarındandır.'),
    _a('Süleymaniye’nin zemini sağlam olmalı.',
        ['Temelin oturmasına zaman tanırım', 'Hemen duvarları yükseltirim', 'Temelsiz inşa ederim'],
        'Anlatıya göre temele büyük özen gösterildi; cami yüzyıllardır depremlere dayandı.'),
    _a('Caminin her köşesinde ses iyi duyulsun istiyorsun.',
        ['Akustiği hesaplar, boş küpler yerleştiririm', 'Duvarlara halı asarım', 'Kubbeyi düz yaparım'],
        'Kubbelerde sesi güzelleştirdiği anlatılan boş küpler kullanıldı.'),
    _a('Edirne’de ustalığını göstereceksin. Kubbe nasıl olsun?',
        ['Sekiz ayağa oturan geniş tek kubbe', 'Onlarca küçük kubbe', 'Ahşap düz çatı'],
        'Selimiye’nin yaklaşık 31 metrelik kubbesi sekiz ayağa oturur.'),
    _a('Selimiye tamamlandı. Onu nasıl anarsın?',
        ['“Ustalık eserim”', '“İlk denemem”', '“Unutulsun”'],
        'Sinan Şehzade’ye çıraklık, Süleymaniye’ye kalfalık, Selimiye’ye ustalık eserim dedi.'),
    _a('Yardımcıların ve çırakların var. Onlara nasıl davranırsın?',
        ['Yetiştirir, iş veririm', 'Bilgimi saklarım', 'Hepsini gönderirim'],
        'Sinan’ın yanında yetişen mimarlar farklı ülkelerde eserler verdi.'),
    _a('Büyükçekmece’de göl ile denizin birleştiği yerden yol geçmeli.',
        ['Çok gözlü bir köprü kurarım', 'Gölü kuruturum', 'Yolu iptal ederim'],
        'Büyükçekmece Köprüsü Sinan’ın önemli eserlerindendir.'),
  ]),
  (ad: 'Dünyanın haritası', kim: 'Sen Piri Reis’sin', ikon: Icons.sailing, adimlar: [
    _a('Gençsin ve denizci olmak istiyorsun.',
        ['Amcam Kemal Reis’le denize açılırım', 'Yalnızca kitap okurum', 'Karada tüccar olurum'],
        'Piri Reis denizciliği amcası Kemal Reis’in yanında öğrendi.'),
    _a('1513: Bir dünya haritası çizeceksin.',
        ['Birçok haritayı karşılaştırıp birleştiririm', 'Hayalimden çizerim', 'Tek bir haritayı kopyalarım'],
        'Yaklaşık yirmi kaynaktan yararlandı; bunlardan biri Kolomb’a ait bir haritaydı.'),
    _a('Haritayı kullananlar kaynağını bilsin istiyorsun.',
        ['Üzerine açıklama notları yazarım', 'Hiçbir şey yazmam', 'Yalnızca süslerim'],
        'Haritanın üzerinde kaynakları ve yerleri anlatan notlar vardır.'),
    _a('1517: Padişah Yavuz Sultan Selim Mısır’da.',
        ['Haritamı ona sunarım', 'Haritayı denize atarım', 'Yabancılara satarım'],
        'Harita Yavuz Sultan Selim’e sunuldu.'),
    _a('Akdeniz’deki denizcilere yardımcı olmak istiyorsun.',
        ['Kitab-ı Bahriye’yi yazarım', 'Bildiklerimi gizlerim', 'Şiir defteri tutarım'],
        'Kitab-ı Bahriye limanları, kıyıları ve tehlikeli yerleri anlatır.'),
    _a('Kitabın yeni hâlini hazırladın.',
        ['Kanuni’ye sunarım', 'Sandığa kaldırırım', 'Yakarım'],
        'Genişletilmiş Kitab-ı Bahriye 1526’da Kanuni’ye sunuldu.'),
    _a('Bir limana yaklaşıyorsun; suyun altında kayalıklar olabilir.',
        ['Derinliği ölçer, not ederim', 'Hızla içeri girerim', 'Gözümü kapatırım'],
        'Kitab-ı Bahriye tehlikeli kıyıları ve güvenli limanları anlatır.'),
    _a('Yeni keşfedilen yerler hakkında bilgi geliyor.',
        ['Araştırıp haritaya işlerim', 'İnanmaz, atarım', 'Gizlice unuturum'],
        '1513 haritasında Atlas Okyanusu’nun batısındaki kıyılar da yer alır.'),
  ]),
  (ad: 'Hekimin defteri', kim: 'Sen İbn Sina’sın', ikon: Icons.medical_services, adimlar: [
    _a('Zor bir felsefe kitabını defalarca okudun ama anlamadın.',
        ['Başka açıklamalar arar, vazgeçmem', 'Kitabı bırakırım', 'Anlamış gibi yaparım'],
        'Kitabı kırk kez okuduğunu, Farabi’nin bir eseriyle anladığını anlatır.'),
    _a('Hükümdar hastalandı ve onu iyileştirdin. Ödül olarak ne istersin?',
        ['Saray kütüphanesine girmeyi', 'Bir sandık altın', 'Büyük bir saray'],
        'Kütüphanede çalışmasına izin verildi.'),
    _a('Bir hastalığın nasıl tedavi edileceğini bilmek istiyorsun.',
        ['Gözlem yapar, sonuçları not ederim', 'İlk akla geleni uygularım', 'Yalnızca söylentiye inanırım'],
        'Gözleme ve deneyime önem verdi.'),
    _a('Verem gibi bazı hastalıkların yayıldığını fark ettin.',
        ['Bulaşıcı olabileceğini yazarım', 'Önemsemem', 'Kimseye söylemem'],
        'Eserinde bazı hastalıkların bulaşıcı olduğuna dikkat çekti.'),
    _a('Bildiklerin çok dağınık.',
        ['“El-Kanun fi’t-Tıb”da düzenlerim', 'Aklımda tutarım', 'Yalnızca bir kişiye anlatırım'],
        'Bu eser Avrupa’da da yüzyıllarca okutuldu.'),
    _a('Karışıklıklar yüzünden şehir değiştirmek zorundasın.',
        ['Yolda da yazmayı sürdürürüm', 'Çalışmayı bırakırım', 'Kitaplarımı unuturum'],
        'Zor koşullarda bile yazmayı ve hasta bakmayı sürdürdü.'),
    _a('Bir ilacın işe yarayıp yaramadığını nasıl anlarsın?',
        ['Dikkatle deneyip sonucu gözlerim', 'Rengine bakarım', 'Fiyatına bakarım'],
        'El-Kanun ilaçların denenmesi için kurallar anlatır.'),
    _a('Sağlıklı kalmak isteyen birine ne öğütlersin?',
        ['Dengeli beslen, hareket et, uyu', 'Hiç hareket etme', 'Uykuyu bırak'],
        'Beslenme, hareket ve uykuya önem verdi.'),
  ]),
  (ad: 'Seyyahın yolu', kim: 'Sen Evliya Çelebi’sin', ikon: Icons.explore, adimlar: [
    _a('Gezmek istiyorsun. İlk nereyi tanırsın?',
        ['Kendi şehrim İstanbul’u', 'En uzak ülkeyi', 'Hiçbir yeri'],
        'Seyahatnamesinin ilk cildi İstanbul’u anlatır.'),
    _a('Uzun yolculuklara nasıl çıkarsın?',
        ['Görevli devlet adamlarının yanında giderim', 'Evde oturup haber beklerim', 'Yalnızca rüyamda gezerim'],
        'Çoğu zaman paşaların ve elçilik heyetlerinin yanında yolculuk etti.'),
    _a('Gittiğin yerde neleri yazarsın?',
        ['Dilleri, yemekleri, yapıları, âdetleri', 'Yalnızca savaşları', 'Hiçbir şeyi'],
        'Günlük hayata dair çok zengin bilgiler bıraktı.'),
    _a('İlginç bir söylenti duydun.',
        ['Merakla kaydederim', 'Duymazdan gelirim', 'Anlatanı sustururum'],
        'Anlatımlarında gözlemler kadar söylenceler de yer alır; bu yüzden dikkatle okunur.'),
    _a('Hezarfen Ahmed Çelebi’nin uçtuğu anlatılıyor.',
        ['Kitabıma yazarım', 'Önemsiz bulurum', 'Başkasının yazmasını beklerim'],
        'Hezarfen’in uçuş hikâyesini bugüne Seyahatname ulaştırdı.'),
    _a('Onlarca yıllık gezilerin bitti.',
        ['On ciltlik eserde toplarım', 'Notlarımı dağıtırım', 'Tek sayfada özetlerim'],
        'Seyahatname on ciltten oluşur.'),
    _a('Gittiğin şehirde bilmediğin bir dil konuşuluyor.',
        ['Sözcük örnekleri not ederim', 'Kulaklarımı kapatırım', 'Hemen dönerim'],
        'Seyahatname’de birçok dil ve ağızdan örnekler vardır.'),
    _a('Yolda büyük bir yapı gördün.',
        ['Ölçülerini ve hikâyesini yazarım', 'Yanından geçip giderim', 'Yıkılmasını beklerim'],
        'Yapıları ayrıntılarıyla anlattı; bu notlar bugün araştırmacılara yardım eder.'),
  ]),
  (ad: 'Gökyüzü hesabı', kim: 'Sen Ali Kuşçu’sun', ikon: Icons.nights_stay, adimlar: [
    _a('Gençsin ve matematiği seviyorsun. Nerede yetişirsin?',
        ['Semerkant’taki bilginlerin yanında', 'Hiç ders almadan', 'Yalnızca çarşıda'],
        'Ali Kuşçu Semerkant’ta yetişti.'),
    _a('Uluğ Bey bir gözlemevi kuruyor.',
        ['Çalışmalarına katılırım', 'Uzak dururum', 'Gözlem gereksiz derim'],
        'Uluğ Bey’in gözlemevi çalışmalarında yer aldı.'),
    _a('Yıldızların yerini nasıl belirlersin?',
        ['Ölçüm yapar, kaydederim', 'Tahmin ederim', 'Masallara bakarım'],
        'Semerkant’ta ayrıntılı yıldız cetvelleri hazırlandı.'),
    _a('Uluğ Bey’den sonra yeni bir yol arıyorsun. Fatih seni çağırıyor.',
        ['İstanbul’a giderim', 'Bilimi bırakırım', 'Daveti yırtarım'],
        'Fatih’in daveti üzerine İstanbul’a geldi.'),
    _a('İstanbul’da ne yaparsın?',
        ['Medresede ders veririm', 'Bildiklerimi saklarım', 'Yalnızca saray şenliklerine giderim'],
        'Ayasofya Medresesi’nde ders verdi.'),
    _a('Ay’ı incelemek istiyorsun.',
        ['Gözlem ve hesapla anlatırım', 'Hiç bakmam', 'Söylentileri yazarım'],
        'Ay’ın evreleri üzerine çalıştığı anlatılır.'),
    _a('Öğrenciler zor bir konuyu anlamıyor.',
        ['Açık ve düzenli bir kitap yazarım', 'Anlamayanı gönderirim', 'Konuyu atlarım'],
        'Matematik ve astronomi üzerine ders kitapları yazdı.'),
    _a('Bilimin ilerlemesi için en çok ne gerekir?',
        ['Merak, ölçüm ve paylaşım', 'Gizlilik', 'Ezberle yetinmek'],
        'Semerkant ile İstanbul arasında bilgi birikimi taşıdı.'),
  ]),
  (ad: 'Suyun ustası', kim: 'Sen Cezeri’sin', ikon: Icons.precision_manufacturing, adimlar: [
    _a('Artuklu sarayında mühendis olarak çalışıyorsun. Hükümdar kolaylık sağlayan bir araç istiyor.',
        ['Kendiliğinden işleyen düzenek tasarlarım', 'Daha çok hizmetli isterim', 'Olmaz derim'],
        'Cezeri sarayda pek çok otomatik düzenek yaptı.'),
    _a('Elektrik yok. Makineni ne çalıştırsın?',
        ['Suyun gücü ve ağırlıklar', 'Pil', 'Benzin'],
        'Düzeneklerinde su, şamandıra ve ağırlıklar kullandı.'),
    _a('Zamanı gösteren eğlenceli bir araç yapacaksın.',
        ['Filli bir su saati yaparım', 'Duvara yazı yazarım', 'Birini saat saydırırım'],
        'Filli saat en ünlü tasarımlarındandır.'),
    _a('Tarladan yükseğe su çıkarmak gerekiyor.',
        ['Dişlili bir su makinesi kurarım', 'Kovayla tek tek taşırım', 'Tarlayı bırakırım'],
        'Su yükselten makineler tasarladı.'),
    _a('Dönme hareketini ileri geri harekete çevirmelisin.',
        ['Krank benzeri bir parça kullanırım', 'Elimle iterim', 'Vazgeçerim'],
        'Krank ve mil düzeni çalışmalarında yer alır.'),
    _a('Başkaları da aynı makineyi yapabilsin istiyorsun.',
        ['Çizimli bir kitap yazarım', 'Parçaları gizlerim', 'Planları yakarım'],
        'Kitabında yapım yöntemlerini çizimlerle anlattı.'),
    _a('Bir tasarım ilk denemede çalışmadı.',
        ['Parçaları dener, düzeltirim', 'Atıp unuturum', 'Çalışıyor derim'],
        'Parçaları deneyerek ve ayarlayarak çalıştığını anlatır.'),
    _a('Abdest alacaklar için kolaylık istiyorsun.',
        ['Su döken otomatik bir düzenek yaparım', 'Suyu kaldırırım', 'Kapıyı kilitlerim'],
        'Su döken otomatlar tasarladı.'),
  ]),
  (ad: 'Sözlerin peşinde', kim: 'Sen Kaşgarlı Mahmud’sun', ikon: Icons.menu_book, adimlar: [
    _a('Türkçenin zenginliğini başkalarına anlatmak istiyorsun.',
        ['Bir sözlük hazırlarım', 'Yalnızca konuşurum', 'Başka dile geçerim'],
        'Divanü Lugati’t-Türk Türkçeyi öğretmek için yazıldı.'),
    _a('Sözcükleri nereden toplarsın?',
        ['Boyları gezip halkı dinlerim', 'Uydururum', 'Tek bir kişiye sorarım'],
        'Türk boyları arasında dolaşarak derleme yaptı.'),
    _a('Araplar da Türkçe öğrensin istiyorsun.',
        ['Açıklamaları Arapça yazarım', 'Hiç açıklama yazmam', 'Yalnızca resim çizerim'],
        'Eser Arapça açıklamalarla yazıldı.'),
    _a('Türklerin yaşadığı yerleri göstermek istiyorsun.',
        ['Bir harita eklerim', 'Liste yapmam', 'Boş sayfa bırakırım'],
        'Divan’da bir dünya haritası bulunur.'),
    _a('Halkın kültürünü de aktarmak istiyorsun.',
        ['Atasözü ve şiir örnekleri koyarım', 'Yalnızca tek sözcük yazarım', 'Kültürü atlarım'],
        'Eserde atasözleri ve şiir parçaları vardır.'),
    _a('Kitabını kime sunarsın?',
        ['Bağdat’ta halifeye', 'Denize', 'Kimseye'],
        'Eser Bağdat’ta Abbasi halifesine sunuldu.'),
    _a('Boylar aynı şeye farklı sözler söylüyor.',
        ['Farkları not ederim', 'Yalnızca birini yazarım', 'Hepsini silerim'],
        'Boyların ağız özelliklerini karşılaştırdı.'),
    _a('Yüzyıllar sonra kitabın ne işe yarasın?',
        ['O günün dilini ve yaşamını tanıtsın', 'Hiç okunmasın', 'Yalnız süs olsun'],
        'Bugün Türk dili ve kültürü için temel kaynaklardandır.'),
  ]),
];

class KararSayfasi extends StatelessWidget {
  const KararSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Kararı Sen Ver')),
      body: Govde(cocuklar: [
        const Text('Tarihin dönüm noktalarında sen olsan ne yapardın?',
            textAlign: TextAlign.center),
        const SizedBox(height: 12),
        for (var i = 0; i < senaryolar.length; i++)
          Satir(
            baslik: senaryolar[i].ad,
            alt:
                '${senaryolar[i].kim} • ${d.yildiz('karar-$i')} / ${senaryolar[i].adimlar.length}',
            ikon: senaryolar[i].ikon,
            renk: kBakir,
            onTap: () => git(context, SenaryoSayfasi(no: i)),
          ),
      ]),
    );
  }
}

class SenaryoSayfasi extends StatefulWidget {
  const SenaryoSayfasi({super.key, required this.no});
  final int no;

  @override
  State<SenaryoSayfasi> createState() => _SenaryoSayfasiState();
}

class _SenaryoSayfasiState extends State<SenaryoSayfasi> {
  late final Senaryo s = senaryolar[widget.no];
  late final karisik = [
    for (final a in s.adimlar) [...a.secenekler]..shuffle()
  ];
  int adim = 0, ayni = 0;
  String? secim;
  int joker = jokerHakki;
  final elenen = <String>{};

  /// Danışman yanlış seçeneklerden birini eler.
  void danis() {
    final dogru = s.adimlar[adim].secenekler.first;
    setState(() {
      elenen.add(karisik[adim].firstWhere((y) => y != dogru));
      joker--;
    });
  }

  String unvan() {
    if (ayni == s.adimlar.length) return 'Tarihle bire bir!';
    if (ayni >= 6) return 'Usta yönetici';
    if (ayni >= 3) return 'Yolun başında bir lider';
    return 'Kendi yolunu çizen biri';
  }

  void sec(String y) {
    final bildi = y == s.adimlar[adim].secenekler.first;
    cevapSesi(context, bildi);
    setState(() {
      secim = y;
      if (bildi) ayni++;
    });
  }

  void ilerle() {
    setState(() {
      adim++;
      secim = null;
      elenen.clear();
    });
    if (adim == s.adimlar.length) {
      Kapsam.of(context)
        ..yildizKaydet('karar-${widget.no}', ayni)
        ..puanEkle(ayni * 10);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bitti = adim == s.adimlar.length;
    return Scaffold(
      appBar: AppBar(title: Text(s.ad)),
      body: Govde(cocuklar: [
        if (bitti) ...[
          Kutlama(ikon: s.ikon, basari: ayni > 1),
          Text('$ayni / ${s.adimlar.length} kararın tarihle aynı',
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          Text('+${ayni * 10} puan', textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(unvan(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 18, color: kBakir, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
          FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Başka bir karar')),
        ] else ...[
          Text('${s.kim} • ${adim + 1} / ${s.adimlar.length}',
              style: const TextStyle(color: kSoluk)),
          const SizedBox(height: 6),
          LinearProgressIndicator(
              value: adim / s.adimlar.length, minHeight: 8, color: kAltin),
          const SizedBox(height: 10),
          Kart(
              renk: kMurekkep,
              child: Text(s.adimlar[adim].durum,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 18, height: 1.5))),
          for (final y in karisik[adim].where((y) => !elenen.contains(y)))
            Kart(
              renk: secim == y ? const Color(0xFFFFF1D6) : Colors.white,
              onTap: secim == null ? () => sec(y) : null,
              child: Text(y, textAlign: TextAlign.center),
            ),
          if (secim == null && joker > 0 && elenen.isEmpty)
            TextButton.icon(
              onPressed: danis,
              icon: const Icon(Icons.support_agent),
              label: Text('Danışmana sor ($joker hak)'),
            ),
          if (secim != null) ...[
            Kart(
              renk: const Color(0xFFCDEBDD),
              child: Column(children: [
                Text(
                    secim == s.adimlar[adim].secenekler.first
                        ? 'Tarihteki kararla aynı!'
                        : 'Tarihte farklı bir yol seçildi.',
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(s.adimlar[adim].gercek, textAlign: TextAlign.center),
              ]),
            ),
            FilledButton(
                onPressed: ilerle,
                child: Text(adim == s.adimlar.length - 1 ? 'Sonucu gör' : 'Devam et')),
          ],
        ],
      ]),
    );
  }
}
