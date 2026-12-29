// Canlı hikâyeler. Yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
// Sahne: mekân|kahraman|başlık|anlatım   Soru: soru|doğru|yanlış|yanlış|yanlış

class Hikaye {
  const Hikaye(this.baslik, this.donem, this.ozet, this.sahneler, this.sorular);
  final String baslik, donem, ozet;
  final List<String> sahneler, sorular;
}

const hikayeler = [
  Hikaye('Yazının doğuşu', 'İlk Çağ', 'İnsanlar sözü kile nasıl sakladı?', [
    'col|gunes|İki nehrin arası|Bundan yaklaşık 5000 yıl önce, Fırat ile Dicle arasındaki topraklarda Sümerler yaşıyordu. Burası Mezopotamya idi. Nehirler toprağı verimli yapıyor, şehirler büyüyordu.',
    'sehir|tahil|Sayılacak çok şey var|Tapınak ambarlarına çuval çuval tahıl, sürü sürü hayvan giriyordu. Görevliler kimin ne getirdiğini aklında tutamaz olmuştu. Bir çare gerekiyordu.',
    'ic|tablet|Kile çizilen resimler|Yaş kil tabletlere küçük resimler çizdiler. Bir başak resmi tahılı, bir öküz başı hayvanı anlatıyordu. Yanına da sayıyı gösteren izler koydular.',
    'ic|kalem|Çivi yazısı|Zamanla resim çizmek yerine, ucu sivriltilmiş kamışı kile bastırmaya başladılar. Ortaya çiviye benzeyen izler çıktı. Bu yazıya çivi yazısı denir.',
    'ic|ogrenci|Tablet evi|Yazmayı öğrenmek yıllar sürüyordu. Çocuklar “tablet evi” denen okullarda aynı işaretleri tekrar tekrar yazardı. Yazıcılar toplumda saygın kişilerdi.',
    'gece|yildiz|Sözler kalıcı oluyor|Artık yalnızca hesaplar değil, masallar, şiirler ve kanunlar da yazılıyordu. Gılgamış Destanı bunların en ünlüsüdür.',
    'gunduz|kitap|Tarih başlıyor|Yazı sayesinde insanların düşündükleri binlerce yıl sonraya ulaştı. Bu yüzden yazının bulunuşu tarihî çağların başlangıcı sayılır.',
  ], [
    'Yazıyı ilk geliştirenlerden sayılan toplum hangisidir?|Sümerler|Romalılar|Vikingler|Aztekler',
    'Sümerler neyin üzerine yazardı?|Kil tablet|Kâğıt|Cam|Kumaş',
    'Bu yazıya ne ad verilir?|Çivi yazısı|El yazısı|Kabartma yazı|Matbaa yazısı',
  ]),
  Hikaye('Kadeş’ten barışa', 'İlk Çağ', 'İki büyük devlet savaştan antlaşmaya', [
    'dag|kale|Hattuşa|Anadolu’nun ortasında, bugünkü Çorum yakınında Hititlerin başkenti Hattuşa vardı. Kalın surları ve aslanlı kapılarıyla güçlü bir şehirdi.',
    'col|piramit|Güneyde Mısır|Güneyde ise firavunların ülkesi Mısır uzanıyordu. İki devlet de Suriye topraklarını ve ticaret yollarını istiyordu.',
    'col|kalkan|Kadeş önünde|MÖ 1274 dolaylarında iki ordu Kadeş şehri yakınında karşılaştı. Firavun II. Ramses savaş arabalarıyla ilerledi, Hititler onu pusuya düşürdü.',
    'col|kilic|Kazanan kim?|Çetin savaşta iki taraf da kesin bir üstünlük kuramadı. Buna rağmen Ramses, tapınak duvarlarında bunu büyük bir zafer olarak anlattırdı.',
    'ic|el|Barış masası|Yaklaşık on beş yıl sonra iki taraf savaşmak yerine anlaşmayı seçti. Hitit kralı III. Hattuşili ile II. Ramses bir antlaşma yaptı.',
    'ic|tablet|Gümüş levha|Antlaşmada saldırmamak ve gerektiğinde yardımlaşmak için söz verildi. Metin gümüş bir levhaya yazıldı, kopyaları kil tabletlerde kaldı.',
    'sehir|dunya|Barışın simgesi|Bu antlaşmanın bir kopyası bugün Birleşmiş Milletler binasında sergilenir. Savaşların konuşarak da bitebileceğini hatırlatır.',
  ], [
    'Hititlerin başkenti neresiydi?|Hattuşa|Efes|Sardes|Truva',
    'Kadeş Antlaşması hangi iki devlet arasındadır?|Hititler ve Mısır|Roma ve Pers|Lidya ve Frigya|Asur ve Urartu',
    'Antlaşmanın kopyası bugün nerede sergilenir?|Birleşmiş Milletler binasında|Ay’da|Bir gemide|Eyfel Kulesi’nde',
  ]),
  Hikaye('Orhun’daki taşlar', 'Orta Çağ', 'Bilge Kağan’ın milletine seslenişi', [
    'dag|at|Bozkırın insanları|Orta Asya’nın geniş bozkırlarında Göktürkler at sırtında yaşıyordu. Atları hem yol arkadaşları hem güçleriydi.',
    'col|cadir|Zor yıllar|Birinci Göktürk Devleti yıkılmış, halk yaklaşık elli yıl başka bir devletin yönetimine girmişti. İnsanlar özgür günleri özlüyordu.',
    'dag|bayrak|Yeniden toparlanış|682 yılında İlteriş Kutluk Kağan dağınık boyları bir araya getirdi. İkinci Göktürk Devleti böyle kuruldu.',
    'ic|el|Üç büyük isim|Sonraki yıllarda Bilge Kağan tahta çıktı. Kardeşi Kül Tigin orduyu yönetti, deneyimli vezir Tonyukuk ise akıl verdi.',
    'gece|yildiz|Kül Tigin’in ölümü|731’de Kül Tigin hayatını kaybetti. Bilge Kağan çok üzüldü ve onun için bir anıt diktirmek istedi.',
    'gunduz|tas|Taşa kazınan sözler|Büyük taşlara Göktürk harfleriyle yazılar kazındı. Bilge Kağan milletine birlik olmayı, tatlı sözlere aldanmamayı öğütledi.',
    'gunduz|buyutec|Sır çözülüyor|Yüzyıllar sonra, 1893’te Danimarkalı bilgin Thomsen bu harfleri okumayı başardı. Böylece taşlar yeniden konuştu.',
  ], [
    'Orhun Yazıtları hangi devlete aittir?|Göktürkler|Selçuklular|Osmanlılar|Hititler',
    'Bilge Kağan’ın kardeşi kimdir?|Kül Tigin|Alp Arslan|Attila|Mete',
    'Yazıtları ilk okuyan bilgin kimdir?|Thomsen|Newton|Edison|Kolomb',
  ]),
  Hikaye('Malazgirt sabahı', 'Orta Çağ', 'Anadolu’nun kapıları açılıyor', [
    'gunduz|at|Selçuklu atlıları|11. yüzyılda Büyük Selçuklu Devleti’nin başında Sultan Alp Arslan vardı. Atlı birlikleri hızlı ve çevikti.',
    'sehir|kale|Bizans’ın kaygısı|Anadolu o sırada Bizans İmparatorluğu’nun elindeydi. İmparator Romen Diyojen, Selçuklu akınlarını durdurmak için büyük bir ordu topladı.',
    'dag|cadir|Malazgirt Ovası|1071 yazında iki ordu bugünkü Muş’un Malazgirt ilçesi yakınında karşılaştı. Bizans ordusu sayıca daha kalabalıktı.',
    'gunduz|el|Sultanın sözü|Anlatıya göre Alp Arslan cuma günü askerlerine seslendi. Beyaz bir elbise giydi ve onlarla birlikte savaşacağını söyledi.',
    'col|kalkan|Hilal taktiği|Selçuklu atlıları geri çekiliyor gibi yaptı. Bizans ordusu ilerleyince yanlardaki birlikler kapandı ve çember oluştu.',
    'ic|el|Esir imparator|Romen Diyojen esir düştü. Alp Arslan ona saygıyla davrandı ve bir antlaşmadan sonra serbest bıraktı.',
    'gunduz|ev|Yeni yurt|26 Ağustos 1071 zaferinden sonra Türk boyları Anadolu’ya yerleşmeye başladı. Zamanla yeni beylikler ve Anadolu Selçuklu Devleti kuruldu.',
  ], [
    'Malazgirt Zaferi hangi yıl kazanıldı?|1071|1453|1299|1923',
    'Selçuklu ordusunun başında kim vardı?|Alp Arslan|Fatih|Osman Gazi|Bilge Kağan',
    'Alp Arslan esir imparatora nasıl davrandı?|Saygıyla davrandı|Zindanda unuttu|Köle yaptı|Sürgün etti',
  ]),
  Hikaye('Cezeri’nin makineleri', 'Orta Çağ', 'Suyla çalışan harika düzenekler', [
    'sehir|kale|Diyarbakır sarayı|12. yüzyılın sonlarında Diyarbakır’da Artuklu hükümdarları yaşıyordu. Sarayda meraklı bir mühendis çalışıyordu: Cezeri.',
    'ic|cark|Atölyede|Cezeri dişlileri, ağırlıkları ve su kaplarını birbirine bağlıyordu. Yaptığı her parçayı dikkatle deniyor, olmazsa baştan yapıyordu.',
    'ic|su|Suyun gücü|Elektrik yoktu; o da suyun akışını kullandı. Dolan ve boşalan kaplar, ipleri çekiyor ve figürleri hareket ettiriyordu.',
    'ic|saat|Filli saat|En ünlü eserlerinden biri fil biçimli su saatidir. Belirli aralıklarla figürler hareket eder, sesle zaman haber verilirdi.',
    'gunduz|el|Abdest makinesi|Su döken ve havlu uzatan otomatik bir düzenek de tasarladı. İşleri kolaylaştıran bu fikirler çağının çok ilerisindeydi.',
    'ic|kitap|Her şeyi yazdı|Hükümdarın isteğiyle buluşlarını bir kitapta topladı. Çizimlerle anlattı ki başkaları da yapabilsin.',
    'gece|yildiz|Robotların atası|Cezeri bugün otomatik makinelerin öncülerinden sayılır. Onun dersi açıktır: merak et, dene, öğrendiğini paylaş.',
  ], [
    'Cezeri düzeneklerinde en çok neyin gücünü kullandı?|Su|Elektrik|Benzin|Güneş paneli',
    'En ünlü saatlerinden biri hangi hayvan biçimindedir?|Fil|Kedi|Balık|Deve',
    'Buluşlarını başkaları öğrensin diye ne yaptı?|Kitap yazdı|Sakladı|Sattı|Yaktı',
  ]),
  Hikaye('Fatih’in gemileri', 'Yeni Çağ', '1453’te karadan yürüyen donanma', [
    'ic|kitap|Surlar ve genç padişah|İstanbul, yani o zamanki adıyla Konstantinopolis, kalın surlarla çevriliydi ve pek çok ordu bu surları aşamamıştı. 21 yaşındaki II. Mehmed ise haritaları inceliyor, geceleri bile plan yapıyordu.',
    'gunduz|cark|Büyük toplar|Edirne’de o güne kadar görülmemiş büyüklükte toplar döktürdü. Boğaz’ın kıyısına da Rumeli Hisarı’nı yaptırdı.',
    'deniz|zincir|Zincirli Haliç|Bizanslılar Haliç’in ağzını kalın bir zincirle kapatmıştı. Osmanlı gemileri içeri giremiyordu.',
    'gece|gemi|Karadan giden gemiler|Bir gece yağlanmış kızaklar hazırlandı. Onlarca gemi tepeler aşılarak Haliç’e indirildi. Sabah surdakiler gözlerine inanamadı.',
    'gunduz|bayrak|29 Mayıs 1453|Son büyük saldırının ardından şehir fethedildi. II. Mehmed artık “Fatih” unvanıyla anılacaktı.',
    'sehir|el|Yeni başkent|Fatih halka can ve inanç güvenliği sözü verdi. İstanbul Osmanlı’nın başkenti oldu. Tarihçiler bu fethi bir çağın kapanışı sayar.',
  ], [
    'Haliç’in girişi neyle kapatılmıştı?|Zincir|Duvar|Ağaç|Buz',
    'Fetih hangi yıl oldu?|1453|1071|1326|1517',
    'Gemiler Haliç’e nasıl ulaştı?|Karadan yürütülerek|Uçurularak|Tünelden|Zinciri aşarak',
  ]),
  Hikaye('Piri Reis’in haritası', 'Yeni Çağ', 'Bir denizcinin dünyayı çizişi', [
    'deniz|gemi|Denizde büyüyen çocuk|Piri, küçük yaşta amcası Kemal Reis’in yanında denize açıldı. Limanları, kayalıkları ve rüzgârları öğrendi.',
    'deniz|kalem|Gördüğünü not eden|Gittiği her yeri yazıyor ve çiziyordu. Bir denizci için doğru bilgi hayat demekti.',
    'ic|harita|Eski haritaları birleştirmek|Gelibolu’da eski ve yeni yaklaşık yirmi kaynaktan yararlandı. Bunlardan birinin Kolomb’un haritasına dayandığını yazdı.',
    'ic|harita|1513 haritası|Ceylan derisine renkli bir dünya haritası çizdi. Atlas Okyanusu, Afrika ve Güney Amerika kıyıları görülebiliyordu.',
    'sehir|el|Saraya armağan|Haritasını 1517’de Mısır’da Yavuz Sultan Selim’e sundu. Günümüze yalnızca bir parçası ulaştı.',
    'ic|kitap|Kitab-ı Bahriye|Akdeniz’in limanlarını anlatan büyük bir denizcilik kitabı da yazdı. Kanuni Sultan Süleyman’a sundu.',
    'gece|yildiz|Yeniden bulunuş|1929’da Topkapı Sarayı müze yapılırken harita parçası fark edildi ve dünyada büyük ilgi uyandırdı.',
  ], [
    'Piri Reis’in ünlü dünya haritası hangi tarihlidir?|1513|1453|1923|1071',
    'Piri Reis’i denize kim alıştırdı?|Amcası Kemal Reis|Fatih|Evliya Çelebi|Marco Polo',
    'Denizcilik kitabının adı nedir?|Kitab-ı Bahriye|Mesnevi|Safahat|Babürname',
  ]),
  Hikaye('Sinan’ın ustalığı', 'Yeni Çağ', 'Askerlikten mimarbaşılığa', [
    'dag|ev|Kayseri’nin köyünden|Sinan, Kayseri’nin Ağırnas köyünde doğdu. Ahşap ve taş işlerine küçük yaşta merak saldı.',
    'gunduz|kopru|Seferlerde öğrendikleri|Yeniçeri olarak birçok sefere katıldı. Köprüler kurdu, farklı ülkelerin yapılarını dikkatle inceledi.',
    'sehir|cark|Mimarbaşı|Yaklaşık elli yaşında Osmanlı’nın baş mimarı oldu. Bu görevi neredeyse elli yıl sürdürdü.',
    'sehir|cami|Çıraklık ve kalfalık|Şehzade Camii için çıraklık, Süleymaniye için kalfalık eserim dediği anlatılır.',
    'ic|su|Şehre su|Yalnız cami yapmadı. Su kemerleri, hamamlar, kervansaraylar ve köprülerle şehirlerin ihtiyaçlarını çözdü.',
    'gunduz|cami|Selimiye|Edirne’deki Selimiye’yi yaparken seksen yaşını geçmişti. Dev kubbesiyle ona “ustalık eserim” dedi.',
    'gece|yildiz|Ayakta kalan eserler|Yapılarının birçoğu yüzyıllar sonra bile sapasağlam. Sinan bize öğrenmenin yaşı olmadığını gösteriyor.',
  ], [
    'Sinan “ustalık eserim” dediği yapı hangisidir?|Selimiye|Ayasofya|Topkapı|Galata Kulesi',
    'Selimiye hangi şehirdedir?|Edirne|Bursa|Konya|Sivas',
    'Sinan nerede doğdu?|Kayseri|İzmir|Trabzon|Van',
  ]),
  Hikaye('Evliya’nın rüyası', 'Yeni Çağ', 'Yarım asır yollarda bir gezgin', [
    'sehir|ev|Meraklı çocuk|Evliya 1611’de İstanbul’da doğdu. Babası sarayın kuyumcubaşısıydı. Evlerine gelen ustaların hikâyelerini dinlemeye bayılırdı.',
    'gece|yildiz|Rüya|Anlattığına göre bir gece rüyasında “Şefaat” diyecekken dili sürçtü, “Seyahat” dedi. O günden sonra yollara düştü.',
    'sehir|kalem|Önce İstanbul|İlk işi kendi şehrini sokak sokak gezmek oldu. Esnafı, çeşmeleri, camileri tek tek yazdı.',
    'dag|at|Uzak diyarlar|Atıyla Anadolu’yu, Balkanları, İran’ı, Arabistan’ı ve Mısır’ı gezdi. Viyana’ya kadar uzandı.',
    'ic|el|Her şeyi merak etti|Yemeklerin tadını, insanların konuşmasını, masalları ve gelenekleri not etti. Bazen abartmayı da severdi.',
    'ic|kitap|Seyahatname|Gördüklerini on ciltlik Seyahatname’de topladı. Bu kitap dönemin hayatını anlatan bir hazinedir.',
    'gunduz|dunya|Senin seyahatnamen|Evliya gibi sen de gezdiğin bir yeri anlatabilirsin. Dikkatle bakan herkes bir şey keşfeder.',
  ], [
    'Evliya Çelebi’nin eserinin adı nedir?|Seyahatname|Divan|Nutuk|Kutadgu Bilig',
    'Evliya Çelebi nerede doğdu?|İstanbul|Ankara|Kahire|Viyana',
    'Seyahatname kaç cilttir?|On|İki|Elli|Yüz',
  ]),
  Hikaye('Hezarfen’in kanatları', 'Yeni Çağ', 'Anlatılan bir uçuş denemesi', [
    'sehir|kale|Galata Kulesi|17. yüzyıl İstanbul’unda Galata Kulesi şehre tepeden bakıyordu. Hezarfen Ahmed Çelebi de gökyüzüne bakıyordu.',
    'gunduz|kus|Kuşları izlemek|Kuşların kanatlarını nasıl kullandığını uzun uzun seyretti. “İnsan da süzülemez mi?” diye düşündü.',
    'ic|cark|Kanat yapımı|Anlatıya göre kendine büyük kanatlar hazırladı ve Okmeydanı’nda denemeler yaptı.',
    'gunduz|kus|Büyük atlayış|Evliya Çelebi’nin yazdığına göre kuleden kendini bıraktı ve lodosla Üsküdar’a kadar uçtu.',
    'sehir|el|Padişahın tepkisi|Yine aynı anlatıya göre IV. Murad onu ödüllendirdi, sonra da Cezayir’e gönderdi.',
    'ic|buyutec|Gerçek mi?|Bu uçuşu yalnızca Evliya Çelebi anlatır. Tarihçiler ayrıntıların abartılı olabileceğini söyler. İyi bir kâşif kaynağı sorgular!',
    'gece|yildiz|Hayal etmek|Gerçek ne olursa olsun, bu hikâye insanın uçma hayalini anlatır. Büyük buluşlar çoğu zaman bir hayalle başlar.',
  ], [
    'Hezarfen’in uçtuğu anlatılan kule hangisidir?|Galata Kulesi|Beyazıt Kulesi|Kız Kulesi|Saat Kulesi',
    'Bu uçuşu anlatan yazar kimdir?|Evliya Çelebi|Piri Reis|Sinan|Cezeri',
    'Tarihçiler bu anlatı için ne der?|Abartılı olabilir|Kesin kanıtlıdır|Fotoğrafı vardır|Geçen yıl olmuştur',
  ]),
  Hikaye('Çanakkale geçilmez', 'Yakın Çağ', '1915’te bir milletin direnişi', [
    'deniz|gemi|Dev donanma|1915’te Birinci Dünya Savaşı sürüyordu. İngiliz ve Fransız gemileri Çanakkale Boğazı’ndan geçip İstanbul’a ulaşmak istiyordu.',
    'gece|zincir|Nusret’in mayınları|Nusret mayın gemisi gizlice Boğaz’ın sularına mayın döşedi. Kimsenin fark etmediği bu iş savaşın kaderini etkiledi.',
    'deniz|kalkan|18 Mart|Büyük donanma saldırıya geçti. Kıyıdaki toplar ve mayınlar karşısında ağır kayıp verip geri çekildi.',
    'dag|bayrak|Karadan çıkarma|25 Nisan’da düşman askerleri Gelibolu Yarımadası’na çıktı. Yarbay Mustafa Kemal birliklerini hızla en kritik tepelere sürdü.',
    'col|cadir|Siperlerde hayat|Aylarca süren savaşta askerler sıcakta, soğukta ve yokluk içinde direndi. Pek çok okul o yıl mezun veremedi.',
    'gunduz|el|Düşmana bile merhamet|Çatışmalar arasında yaralılara yardım edildiği, yiyecek paylaşıldığı anlatılır. İnsanlık savaşta bile unutulmadı.',
    'gunduz|cicek|Şehitleri anmak|Ocak 1916’da düşman tamamen çekildi. Her 18 Mart’ta şehitlerimizi saygıyla anıyoruz.',
  ], [
    'Boğaz’a mayın döşeyen gemi hangisidir?|Nusret|Ertuğrul|Bandırma|Yavuz',
    'Deniz zaferi hangi gün kazanıldı?|18 Mart 1915|23 Nisan 1920|29 Ekim 1923|30 Ağustos 1922',
    'Gelibolu’da öne çıkan komutan kimdir?|Mustafa Kemal|Barbaros|Turgut Reis|Alp Arslan',
  ]),
  Hikaye('Samsun’a doğru', 'Yakın Çağ', 'Bandırma Vapuru’nun yolculuğu', [
    'sehir|gemi|Zor günler|1918’de savaş bittiğinde yurdun birçok yeri işgal edilmeye başlandı. İstanbul’da düşman gemileri demirliydi.',
    'ic|harita|Bir karar|Mustafa Kemal Paşa, kurtuluşun Anadolu’da halkla birlikte mümkün olacağını düşünüyordu. Ordu müfettişi göreviyle yola çıkacaktı.',
    'deniz|gemi|Bandırma Vapuru|16 Mayıs 1919’da eski ve küçük bir vapurla İstanbul’dan ayrıldı. Karadeniz dalgalıydı.',
    'gunduz|bayrak|19 Mayıs|Vapur 19 Mayıs 1919’da Samsun’a ulaştı. Millî Mücadele’nin adımları böyle hızlandı.',
    'sehir|el|Amasya, Erzurum, Sivas|Amasya’da milletin bağımsızlığını yine milletin kararlılığının kurtaracağı duyuruldu. Erzurum ve Sivas’ta kongreler toplandı.',
    'ic|meclis|Ankara|Aralık 1919’da Ankara’ya gelindi. Halkın temsilcileri için yeni bir meclis hazırlığı başladı.',
    'gunduz|cocuk|Gençlere armağan|Atatürk 19 Mayıs’ı gençlere armağan etti. Bugün Atatürk’ü Anma, Gençlik ve Spor Bayramı olarak kutlanır.',
  ], [
    'Mustafa Kemal Samsun’a hangi vapurla gitti?|Bandırma|Nusret|Ertuğrul|Savarona',
    'Samsun’a hangi tarihte çıkıldı?|19 Mayıs 1919|23 Nisan 1920|29 Ekim 1923|10 Kasım 1938',
    '19 Mayıs kime armağan edildi?|Gençlere|Çiftçilere|Öğretmenlere|Denizcilere',
  ]),
  Hikaye('Meclis açılıyor', 'Yakın Çağ', '23 Nisan 1920’de Ankara', [
    'sehir|meclis|İstanbul’da baskı|Mart 1920’de İstanbul resmen işgal edildi. Meclis’teki bazı vekiller tutuklandı. Milletin yeni bir meclise ihtiyacı vardı.',
    'dag|at|Yollara düşen vekiller|Temsilciler at sırtında, kağnıyla, yürüyerek Ankara’ya geldi. Yolculuk kimi zaman haftalar sürdü.',
    'ic|ev|Küçük bir bina|Meclis için sade bir bina hazırlandı. Sıraların bir kısmı yakındaki bir okuldan getirildi, lamba ile aydınlanıldı.',
    'gunduz|bayrak|23 Nisan 1920|Cuma günü kalabalık bir törenle Büyük Millet Meclisi açıldı. Mustafa Kemal başkan seçildi.',
    'ic|el|Egemenlik milletin|Meclis, ülkeyi milletin seçtiği temsilcilerin yöneteceğini ilan etti. Kurtuluş Savaşı buradan yönetildi.',
    'sehir|cicek|Cumhuriyete giden yol|Zaferden sonra 29 Ekim 1923’te aynı Meclis Cumhuriyet’i ilan etti.',
    'gunduz|cocuk|Çocukların bayramı|Atatürk bu günü çocuklara armağan etti. 23 Nisan’da dünyanın pek çok yerinden çocuklar Türkiye’de buluşur.',
  ], [
    'Büyük Millet Meclisi hangi şehirde açıldı?|Ankara|İstanbul|İzmir|Sivas',
    'Meclis hangi tarihte açıldı?|23 Nisan 1920|19 Mayıs 1919|30 Ağustos 1922|29 Ekim 1923',
    '23 Nisan kime armağan edildi?|Çocuklara|Gençlere|Askerlere|Gezginlere',
  ]),
  Hikaye('Aya ilk adım', 'Yakın Çağ', 'İnsanlığın gökyüzü yolculuğu', [
    'gece|yildiz|Hep yukarı baktık|İnsanlar binlerce yıl Ay’a bakıp masallar anlattı. Bir gün oraya gidilebileceği hayal gibiydi.',
    'gunduz|roket|Uzay yarışı|1957’de ilk yapay uydu, 1961’de ilk insan uzaya gönderildi. İki büyük ülke yarışıyordu.',
    'ic|cark|Binlerce kişinin işi|Mühendisler, matematikçiler, terziler ve pilotlar yıllarca çalıştı. Her hesap defalarca kontrol edildi.',
    'gunduz|roket|Apollo 11|16 Temmuz 1969’da dev bir roket üç astronotla havalandı: Armstrong, Aldrin ve Collins.',
    'gece|ay|İniş|20 Temmuz’da Kartal adlı araç Ay’a kondu. Armstrong merdivenden indi ve ilk insan izini bıraktı.',
    'gece|bayrak|Ay’da çalışma|Astronotlar taş topladı ve deney araçları kurdu. Collins ise Ay’ın çevresinde onları bekliyordu.',
    'deniz|dunya|Eve dönüş|24 Temmuz’da kapsül okyanusa indi. İnsanlık, birlikte çalışınca ne kadar uzağa gidebileceğini gördü.',
  ], [
    'Ay’a ilk ayak basan kimdir?|Armstrong|Gagarin|Edison|Newton',
    'İlk Ay inişi hangi yıl oldu?|1969|1957|1923|2001',
    'Uzay aracının adı nedir?|Apollo 11|Nusret|Bandırma|Titanik',
  ]),
  Hikaye('İbn Sina’nın merakı', 'Orta Çağ', 'Hastaları iyileştiren bilgin', [
    'sehir|cocuk|Buhara’da bir çocuk|Yaklaşık bin yıl önce Buhara yakınlarında İbn Sina adında bir çocuk doğdu. Soru sormayı ve okumayı çok severdi.',
    'ic|kitap|Kitaplarla geçen yıllar|Küçük yaşta pek çok şey öğrendi. Matematik, felsefe ve tıp kitaplarını dikkatle okudu, anlamadığı yere tekrar döndü.',
    'ic|el|Genç hekim|Henüz çok gençken hekim olarak tanındı. Anlatıya göre hükümdarı iyileştirince saray kütüphanesinde çalışmasına izin verildi.',
    'col|at|Uzun yolculuklar|Ülkesindeki karışıklıklar yüzünden şehir şehir dolaştı. Zor günlerde bile yazmayı ve hasta bakmayı bırakmadı.',
    'ic|kalem|Tıp Kanunu|Bildiklerini düzenli biçimde “El-Kanun fi’t-Tıb” adlı büyük eserde topladı. Hastalıkları, belirtilerini ve ilaçları anlattı.',
    'sehir|dunya|Yüzyıllarca okutuldu|Bu eser Latinceye çevrildi ve Avrupa’da yüzyıllar boyunca tıp derslerinde kullanıldı.',
    'gece|yildiz|Merakın gücü|İbn Sina’nın hikâyesi bize şunu söyler: merak eden, sabırla okuyan ve gözlem yapan kişi insanlığa yararlı olabilir.',
  ], [
    'İbn Sina en çok hangi alandaki eseriyle tanınır?|Tıp|Denizcilik|Mimarlık|Resim',
    'Büyük tıp eserinin adı nedir?|El-Kanun fi’t-Tıb|Seyahatname|Kitab-ı Bahriye|Mesnevi',
    'Eseri Avrupa’da nasıl kullanıldı?|Tıp derslerinde okutuldu|Harita yapımında|Gemi yapımında|Hiç kullanılmadı',
  ]),
  Hikaye('İpek Yolu’nda bir kervan', 'Orta Çağ', 'Malların ve bilgilerin yolculuğu', [
    'col|at|Yola çıkış|Çin’den Akdeniz’e doğru uzanan yollarda kervanlar ilerlerdi. Develer ve atlar ipek, baharat ve kâğıt taşırdı.',
    'dag|cadir|Zorlu geçitler|Yolcular yüksek dağlardan ve geniş çöllerden geçerdi. Bir yolculuk aylarca sürebilirdi, bu yüzden birlikte hareket ederlerdi.',
    'sehir|ev|Kervansaray|Anadolu’da Selçuklular yollar üzerine kervansaraylar yaptırdı. Yolcular burada dinlenir, hayvanlarını doyurur, güvenle uyurdu.',
    'sehir|dunya|Pazar yerleri|Semerkant ve Konya gibi şehirlerde farklı diller konuşan insanlar buluşurdu. Alışveriş yaparken birbirlerinden yeni şeyler öğrenirlerdi.',
    'ic|kitap|Bilgi de yolculuk eder|Yalnızca mallar değil, buluşlar ve hikâyeler de taşındı. Kâğıt yapımı bu yollar boyunca batıya yayıldı.',
    'deniz|gemi|Deniz yolları|Zamanla denizciler yeni yollar buldu ve ticaretin büyük bölümü gemilere geçti. Eski kervan yolları sakinleşti.',
    'gece|yildiz|Kalan izler|Bugün Anadolu’da pek çok kervansaray hâlâ ayakta. Her biri uzaktan gelen yolcuların hikâyesini hatırlatır.',
  ], [
    'İpek Yolu’nda yolcuların dinlendiği yapıya ne denir?|Kervansaray|Saat kulesi|Tersane|Rasathane',
    'Bu yollarla batıya yayılan buluşlardan biri hangisidir?|Kâğıt yapımı|Telefon|Elektrik|Otomobil',
    'Yollarda sık taşınan mallardan biri hangisidir?|İpek|Plastik|Petrol|Pil',
  ]),
];
