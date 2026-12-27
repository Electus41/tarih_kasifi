// Kişi kayıtları. Yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
// Biçim: ad|kategori|dönem|unvan|hayat|biliyor muydun

const kategoriler = [
  'Hükümdar',
  'Bilim',
  'Sanat ve Edebiyat',
  'Kahraman',
  'Gezgin',
  'Dünyadan',
];

class Kisi {
  const Kisi(this.ad, this.kategori, this.donem, this.unvan, this.hayat,
      this.bilgi);

  factory Kisi.coz(String satir) {
    final p = satir.split('|');
    return Kisi(p[0], int.parse(p[1]), p[2], p[3], p[4], p[5]);
  }

  final String ad, donem, unvan, hayat, bilgi;
  final int kategori;
}

final List<Kisi> kisiler = [for (final s in kisiSatirlari) Kisi.coz(s)];

const kisiSatirlari = [
  // Hükümdarlar
  'Mete Han|0|MÖ 3. yüzyıl|Asya Hun hükümdarı|Asya Hun Devleti’ni güçlendirdi ve geniş bir alanda birlik kurdu. Ordusunu disiplinli birliklere ayırdı.|Ordudaki onlu düzen onunla anılır.',
  'Attila|0|5. yüzyıl|Avrupa Hun hükümdarı|Avrupa Hunlarını en güçlü dönemine ulaştırdı. Doğu ve Batı Roma üzerinde büyük baskı kurdu.|Adı pek çok Avrupa destanında farklı biçimlerde geçer.',
  'Bumin Kağan|0|6. yüzyıl|Göktürk Devleti’nin kurucusu|552 yılında Göktürk Devleti’ni kurdu. Kardeşi İstemi batı kanadını yönetti.|Kurduğu devlet Türk adını taşıyan ilk büyük devlettir.',
  'Bilge Kağan|0|683–734|Göktürk kağanı|İkinci Göktürk Devleti’ni kardeşi Kül Tigin ve veziri Tonyukuk ile güçlendirdi. Halkın refahına önem verdi.|Sözleri Orhun Yazıtları’nda bugün de okunabilir.',
  'Tuğrul Bey|0|yaklaşık 993–1063|Büyük Selçuklu sultanı|Büyük Selçuklu Devleti’nin kurucularındandır. Dandanakan Zaferi’yle devletinin yolunu açtı.|1055’te Bağdat’a girerek halifenin koruyucusu oldu.',
  'Alp Arslan|0|1029–1072|Selçuklu sultanı|Büyük Selçuklu Devleti’ni genişletti. 1071 Malazgirt Zaferi ile Anadolu’nun kapılarını Türklere açtı.|Veziri Nizamülmülk dönemin en ünlü devlet adamlarındandır.',
  'Melikşah|0|1055–1092|Selçuklu sultanı|Büyük Selçuklu Devleti onun döneminde en geniş sınırlarına ulaştı. Bilim insanlarını destekledi.|Döneminde Celali Takvimi hazırlandı.',
  'II. Kılıç Arslan|0|yaklaşık 1115–1192|Anadolu Selçuklu sultanı|Anadolu’da birliği güçlendirdi. 1176 Miryokefalon Zaferi’ni kazandı.|Bu zafer Anadolu’daki Türk varlığını pekiştirdi.',
  'Alaeddin Keykubad|0|yaklaşık 1190–1237|Anadolu Selçuklu sultanı|Ticareti, denizciliği ve imarı geliştirdi. Alanya’yı alarak Akdeniz’de güç kazandı.|Alanya adı onun adından gelir.',
  'Selahaddin Eyyubi|0|1138–1193|Eyyubi sultanı|Mısır ve Suriye’yi yönetti, 1187’de Kudüs’ü aldı. Cömertliği ve adaletiyle anılır.|Rakipleri bile onun nezaketinden söz etmiştir.',
  'Osman Gazi|0|yaklaşık 1258–1326|Osmanlı’nın kurucusu|Söğüt çevresindeki küçük bir beyliği büyüttü. Devletine adını verdi.|Osmanlı adı onun adından gelir.',
  'Orhan Gazi|0|yaklaşık 1281–1362|Osmanlı hükümdarı|Bursa’yı aldı ve devlet teşkilatını geliştirdi. İlk düzenli birlikleri kurdu.|Onun döneminde Osmanlılar Rumeli’ye geçti.',
  'Yıldırım Bayezid|0|1360–1403|Osmanlı padişahı|Hızlı seferleriyle Yıldırım diye anıldı. 1396 Niğbolu Zaferi’ni kazandı.|İstanbul Boğazı’na Anadolu Hisarı’nı yaptırdı.',
  'Fatih Sultan Mehmet|0|1432–1481|Osmanlı padişahı|1453’te İstanbul’u fethetti. Bilime ve sanata değer verdi.|Birkaç dil bildiği ve şiir yazdığı bilinir.',
  'Yavuz Sultan Selim|0|1470–1520|Osmanlı padişahı|Kısa saltanatında Mısır’ı aldı ve sınırları genişletti. Hazineyi güçlendirdi.|Selimî mahlasıyla Farsça şiirler yazdı.',
  'Kanuni Sultan Süleyman|0|1494–1566|Osmanlı padişahı|46 yıl tahtta kaldı. Kanunları düzenledi, devlet en parlak dönemlerinden birini yaşadı.|Muhibbi mahlasıyla pek çok şiir yazdı.',
  'IV. Murad|0|1612–1640|Osmanlı padişahı|Genç yaşta tahta çıktı. Düzeni sağlamaya çalıştı ve Bağdat’ı aldı.|Topkapı’daki Bağdat Köşkü bu seferin anısınadır.',
  'II. Mahmud|0|1785–1839|Osmanlı padişahı|Yeniçeri Ocağı’nı kaldırdı ve pek çok yenilik yaptı. Modern okullar açtırdı.|İlk resmî gazete Takvim-i Vekayi onun döneminde çıktı.',
  'II. Abdülhamid|0|1842–1918|Osmanlı padişahı|Eğitim kurumlarını ve demiryollarını yaygınlaştırdı. Döneminde ilk anayasa ilan edildi.|Marangozluğa meraklıydı.',
  'Babür Şah|0|1483–1530|Babür Devleti’nin kurucusu|Hindistan’da uzun ömürlü bir devlet kurdu. Şair ve yazardı.|Hatıralarını Babürname adlı eserde anlattı.',
  // Bilim
  'Harezmi|1|yaklaşık 780–850|Matematikçi|Bağdat’ta çalıştı. Cebir üzerine kitabıyla matematiğe yön verdi.|“Algoritma” sözü onun adından gelir.',
  'Farabi|1|yaklaşık 872–950|Filozof|Mantık, felsefe ve müzik üzerine yazdı. Aristoteles’i yorumlamasıyla tanındı.|“İkinci Öğretmen” diye anılır.',
  'İbn Sina|1|980–1037|Hekim ve filozof|Genç yaşta hekim oldu. Tıp Kanunu adlı eseri yüzyıllarca okutuldu.|Batı’da Avicenna adıyla bilinir.',
  'Biruni|1|973–yaklaşık 1050|Bilgin|Astronomi, coğrafya ve matematikte çalıştı. Ölçüm ve gözleme önem verdi.|Dünya’nın yarıçapını şaşırtıcı bir doğrulukla hesapladı.',
  'İbn Heysem|1|yaklaşık 965–1040|Fizikçi|Işık ve görme üzerine deneyler yaptı. Optik Kitabı ile tanınır.|Deneye dayalı yöntemin öncülerindendir.',
  'Cezeri|1|yaklaşık 1136–1206|Mühendis|Diyarbakır’da Artuklu sarayında çalıştı. Su saatleri ve otomatik düzenekler tasarladı.|Fil biçimli su saati çok ünlüdür.',
  'Ömer Hayyam|1|1048–1131|Matematikçi ve şair|Denklemler ve takvim üzerine çalıştı. Rubaileriyle de tanınır.|Celali Takvimi’ni hazırlayanlardandır.',
  'İbn Haldun|1|1332–1406|Tarihçi ve düşünür|Toplumların nasıl yükselip çöktüğünü inceledi. Mukaddime adlı eseri ünlüdür.|Sosyolojinin öncülerinden sayılır.',
  'Uluğ Bey|1|1394–1449|Gök bilimci hükümdar|Semerkant’ta büyük bir rasathane kurdu. Yıldız katalogu hazırlattı.|Ay’daki bir kratere adı verilmiştir.',
  'Ali Kuşçu|1|1403–1474|Gök bilimci|Semerkant’ta yetişti. İstanbul’da matematik ve astronomi okuttu.|Fatih’in daveti üzerine İstanbul’a geldi.',
  'Akşemseddin|1|1389–1459|Âlim ve hekim|Fatih’in hocalarındandır. Tıp üzerine de yazdı.|Hastalıkların gözle görülmeyen tohumlarla yayıldığını yazdı.',
  'Takiyüddin|1|1526–1585|Gök bilimci|İstanbul’da bir rasathane kurdu. Gözlem araçları ve mekanik saatler üzerine çalıştı.|Saniyeyi ölçebilen saatlerden söz etti.',
  'Kâtip Çelebi|1|1609–1657|Bilgin|Coğrafya, tarih ve kitap bilgisi üzerine eserler verdi. Cihannüma’yı yazdı.|Binlerce kitabı tanıtan büyük bir katalog hazırladı.',
  'Aziz Sancar|1|1946–|Biyokimyacı|Mardin’in Savur ilçesinde doğdu. DNA onarımı araştırmalarıyla 2015 Nobel Kimya Ödülü’nü paylaştı.|Nobel madalyasını Anıtkabir Müzesi’ne armağan etti.',
  'Cahit Arf|1|1910–1997|Matematikçi|Cebir alanında önemli çalışmalar yaptı. Türkiye’de bilimin gelişmesine emek verdi.|10 liralık banknotta portresi yer aldı.',
  // Sanat ve Edebiyat
  'Kaşgarlı Mahmud|2|11. yüzyıl|Dil bilgini|Türk boylarını gezerek sözcük derledi. Divanü Lugati’t-Türk’ü yazdı.|Eserinde bir dünya haritası da vardır.',
  'Yusuf Has Hacib|2|11. yüzyıl|Şair ve devlet adamı|Kutadgu Bilig’i yazdı. Adalet, akıl ve mutluluk üzerine öğütler verdi.|Kitabın adı “mutluluk veren bilgi” anlamına gelir.',
  'Ahmed Yesevi|2|yaklaşık 1093–1166|Mutasavvıf şair|Orta Asya’da sade Türkçeyle hikmetler söyledi. Pek çok kişiyi etkiledi.|Şiirlerine “hikmet” adı verilir.',
  'Mevlana|2|1207–1273|Düşünür ve şair|Konya’da yaşadı. Mesnevi ile hoşgörü ve sevgi düşüncesini anlattı.|Belh’te doğmuştur.',
  'Hacı Bektaş Veli|2|13. yüzyıl|Gönül önderi|Anadolu’da insan sevgisi ve hoşgörü öğretti. Düşünceleri yüzyıllarca yaşadı.|Nevşehir’deki ilçe onun adını taşır.',
  'Yunus Emre|2|yaklaşık 1238–1320|Halk şairi|Sade Türkçesiyle insan sevgisini şiirlerine taşıdı.|Anadolu’da pek çok yer onun mezarına sahip olduğunu söyler.',
  'Nasreddin Hoca|2|13. yüzyıl|Halk bilgesi|Güldürürken düşündüren fıkralarıyla tanınır. Akşehir’le anılır.|Fıkraları pek çok dile çevrilmiştir.',
  'Ali Şir Nevai|2|1441–1501|Şair|Türkçenin edebiyat dili olarak gücünü gösterdi. Çağatayca büyük eserler verdi.|Muhakemetü’l-Lugateyn’de Türkçeyi savundu.',
  'Fuzuli|2|yaklaşık 1483–1556|Divan şairi|Azerbaycan Türkçesiyle derin duygulu şiirler yazdı. Leyla ile Mecnun’u ünlüdür.|Bağdat çevresinde yaşadı.',
  'Baki|2|1526–1600|Divan şairi|Osmanlı şiirinin büyük ustalarındandır. İstanbul Türkçesini ustaca kullandı.|“Sultanü’ş-şuara”, yani şairlerin sultanı diye anıldı.',
  'Mimar Sinan|2|yaklaşık 1490–1588|Mimar|Süleymaniye ve Selimiye gibi yapılarla Osmanlı mimarisine damga vurdu.|Selimiye’ye “ustalık eserim” dediği aktarılır.',
  'Itri|2|yaklaşık 1640–1712|Besteci|Klasik Türk müziğinin büyük bestecilerindendir. Dinî ve din dışı eserler verdi.|Bayram tekbirinin bestesi ona atfedilir.',
  'Dede Efendi|2|1778–1846|Besteci|Yüzlerce eser besteledi. Saray ve Mevlevi müziğinde iz bıraktı.|Eserleri bugün de sıkça seslendirilir.',
  'Levni|2|yaklaşık 1680–1732|Nakkaş|Lale Devri’nin ünlü minyatür sanatçısıdır. Renkli ve canlı figürler çizdi.|Surname-i Vehbi’nin resimlerini yaptı.',
  'Osman Hamdi Bey|2|1842–1910|Ressam ve müzeci|Arkeolojik kazılar yaptı, müzeciliğin gelişmesini sağladı. Kaplumbağa Terbiyecisi’ni resmetti.|İstanbul Arkeoloji Müzeleri onun emeğiyle büyüdü.',
  'Namık Kemal|2|1840–1888|Yazar ve şair|Vatan ve özgürlük düşüncesini eserlerine taşıdı. Vatan yahut Silistre’yi yazdı.|“Vatan şairi” diye anılır.',
  'Mehmet Akif Ersoy|2|1873–1936|Şair|İstiklal Marşı’nın şairidir. Şiirlerini Safahat’ta topladı.|Marş için verilen ödülü bir hayır kurumuna bağışladı.',
  'Halide Edib Adıvar|2|1884–1964|Yazar|Millî Mücadele’ye katıldı. Romanları ve anılarıyla dönemi anlattı.|Sinekli Bakkal en bilinen romanlarındandır.',
  'Ömer Seyfettin|2|1884–1920|Hikâyeci|Sade Türkçe akımının öncülerindendir. Kaşağı ve Forsa gibi hikâyeler yazdı.|Askerlik de yapmıştır.',
  'Âşık Veysel|2|1894–1973|Halk ozanı|Sivas’ta yetişti. Sazıyla toprağı, dostluğu ve sevgiyi anlattı.|Küçük yaşta görme yetisini kaybetti.',
  // Kahramanlar
  'Mustafa Kemal Atatürk|3|1881–1938|Cumhuriyet’in kurucusu|Millî Mücadele’ye önderlik etti. Türkiye Cumhuriyeti’nin ilk cumhurbaşkanı oldu.|23 Nisan’ı çocuklara armağan etti.',
  'İsmet İnönü|3|1884–1973|Asker ve devlet adamı|Millî Mücadele’de komutanlık yaptı, Lozan’da heyetin başındaydı. İkinci cumhurbaşkanıdır.|Soyadını İnönü Muharebeleri’nden aldı.',
  'Kazım Karabekir|3|1882–1948|Komutan|Doğu Cephesi’ni yönetti. Kimsesiz çocukların eğitimiyle ilgilendi.|Çocuklar için şiirler ve oyunlar yazdı.',
  'Fevzi Çakmak|3|1876–1950|Mareşal|Millî Mücadele’de Genelkurmay’ı yönetti. Uzun yıllar ordunun başında kaldı.|Mareşal rütbesi alan iki kişiden biridir.',
  'Seyit Onbaşı|3|1889–1939|Topçu eri|Çanakkale’de ağır bir top mermisini taşımasıyla anılır. Balıkesir’in Havran ilçesindendir.|Anıtları Çanakkale ve Havran’da görülebilir.',
  'Nene Hatun|3|1857–1955|Halk kahramanı|93 Harbi’nde Erzurum’un savunulmasında gösterdiği cesaretle anılır.|Aziziye Tabyası’yla özdeşleşmiştir.',
  'Şerife Bacı|3|20. yüzyıl başı|Millî Mücadele kahramanı|Kastamonu yolunda cepheye malzeme taşırken donarak hayatını kaybettiği anlatılır.|Kastamonu’da anıtı vardır.',
  'Sütçü İmam|3|1878–1922|Millî Mücadele kahramanı|Kahramanmaraş’ta işgale karşı direnişi başlatanlardan sayılır.|Kahramanmaraş’taki üniversite onun adını taşır.',
  'Şahin Bey|3|1877–1920|Kuva-yi Milliye komutanı|Antep savunmasında yolu tutarak direndi.|Gaziantep’in bir ilçesi Şahinbey adını taşır.',
  'Barbaros Hayreddin Paşa|3|yaklaşık 1478–1546|Kaptanıderya|Osmanlı donanmasını yönetti. 1538 Preveze Deniz Zaferi’ni kazandı.|Sakalının renginden Barbaros diye anıldı.',
  'Turgut Reis|3|yaklaşık 1485–1565|Denizci|Akdeniz’de ünlü bir kaptandı. Trablus’un yönetiminde bulundu.|Bodrum yakınındaki Turgutreis adını ondan alır.',
  'Gazi Osman Paşa|3|1832–1900|Komutan|93 Harbi’nde Plevne’yi aylarca savundu.|Plevne Marşı bu savunmayı anlatır.',
  'Sabiha Gökçen|3|1913–2001|Havacı|Türkiye’nin ilk kadın savaş pilotlarındandır. Genç havacılar yetiştirdi.|İstanbul’daki bir havalimanı onun adını taşır.',
  // Gezginler
  'İbn Battuta|4|1304–1369|Gezgin|Fas’tan yola çıkıp Çin’e kadar uzanan yolculuklar yaptı. Anadolu’yu da gezdi.|Yaklaşık otuz yıl yollarda kaldı.',
  'Marco Polo|4|1254–1324|Venedikli gezgin|İpek Yolu üzerinden Çin’e gitti. Gördüklerini anlattığı kitap Avrupa’da merak uyandırdı.|Kâğıt paradan söz etmesi şaşkınlık yarattı.',
  'Piri Reis|4|yaklaşık 1470–1554|Denizci ve haritacı|1513 tarihli dünya haritası ve Kitab-ı Bahriye ile tanınır.|Haritasının bir parçası Topkapı Sarayı’nda korunur.',
  'Seydi Ali Reis|4|1498–1563|Denizci ve yazar|Hint Okyanusu’nda fırtınayla sürüklendi, karadan uzun bir yolculukla döndü.|Yolculuğunu Mir’atü’l-Memalik’te anlattı.',
  'Evliya Çelebi|4|1611–yaklaşık 1685|Gezgin|Gezdiği yerleri on ciltlik Seyahatname’sinde anlattı.|Yemekleri, masalları ve şiveleri bile not etti.',
  'Kristof Kolomb|4|1451–1506|Denizci|1492’de Atlas Okyanusu’nu aşıp Amerika’ya ulaştı.|Hindistan’a vardığını sanmıştı.',
  'Macellan|4|1480–1521|Denizci|Dünya çevresini dolaşan ilk deniz seferini başlattı. Yolculuk onsuz tamamlandı.|Büyük Okyanus’a “Pasifik”, yani sakin adını verdi.',
  'Yuri Gagarin|4|1934–1968|Kozmonot|1961’de uzaya çıkan ilk insan oldu.|Dünya çevresindeki turu yaklaşık iki saatten kısa sürdü.',
  'Neil Armstrong|4|1930–2012|Astronot|1969’da Ay’a ayak basan ilk insan oldu.|Ay’dan insanlık için büyük bir adım attığını söyledi.',
  // Dünyadan
  'Sokrates|5|MÖ 470–399|Filozof|Sorular sorarak insanları düşünmeye çağırdı. Hiç kitap yazmadı.|Onu öğrencisi Platon’un eserlerinden tanırız.',
  'Aristoteles|5|MÖ 384–322|Filozof ve bilim insanı|Mantıktan canlılar bilimine pek çok alanda çalıştı.|Büyük İskender’in öğretmeniydi.',
  'Büyük İskender|5|MÖ 356–323|Makedonya kralı|Genç yaşta geniş bir imparatorluk kurdu. Anadolu’dan Hindistan’a ilerledi.|Gordion düğümünü kestiği anlatılır.',
  'Arşimet|5|MÖ 287–212|Matematikçi ve mucit|Kaldıraç ve sıvıların kaldırma kuvveti üzerine çalıştı.|“Buldum!” anlamındaki “Eureka” sözüyle anılır.',
  'Kleopatra|5|MÖ 69–30|Mısır kraliçesi|Mısır’ı zor bir dönemde yönetti. Birkaç dil konuşurdu.|Tarsus’u ziyaret ettiği bilinir.',
  'Gutenberg|5|yaklaşık 1400–1468|Matbaacı|Hareketli metal harflerle baskıyı Avrupa’da geliştirdi.|Bu buluş kitapları çok daha ulaşılır yaptı.',
  'Leonardo da Vinci|5|1452–1519|Sanatçı ve mucit|Mona Lisa’yı yaptı. Uçan araçlar ve makineler tasarladı.|Notlarını çoğu zaman ters yazardı.',
  'Kopernik|5|1473–1543|Gök bilimci|Gezegenlerin Güneş çevresinde döndüğünü savundu.|Büyük eseri ömrünün sonunda basıldı.',
  'Galileo Galilei|5|1564–1642|Gök bilimci|Teleskopla gökyüzünü inceledi. Jüpiter’in dört büyük uydusunu gördü.|Modern bilimin öncülerindendir.',
  'Isaac Newton|5|1643–1727|Fizikçi|Hareket yasalarını ve kütle çekimini açıkladı.|Düşen elma hikâyesiyle anılır.',
  'Louis Pasteur|5|1822–1895|Bilim insanı|Mikroplar üzerine çalıştı ve aşılar geliştirdi.|Pastörizasyon adını ondan alır.',
  'Marie Curie|5|1867–1934|Fizikçi ve kimyacı|Radyoaktiflik üzerine çalıştı. İki ayrı bilim dalında Nobel aldı.|Nobel kazanan ilk kadındır.',
  'Thomas Edison|5|1847–1931|Mucit|Kullanışlı ampulü ve ses kayıt cihazını geliştirdi.|Binden fazla patenti vardır.',
  'Albert Einstein|5|1879–1955|Fizikçi|Görelilik kuramlarıyla evrene bakışı değiştirdi.|Keman çalmayı severdi.',
  'Florence Nightingale|5|1820–1910|Hemşire|Modern hemşireliğin öncüsüdür. İstanbul Üsküdar’da yaralılara baktı.|“Lambalı Kadın” diye anılır.',
];
