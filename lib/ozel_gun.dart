// Özel günler. Yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'tekrar.dart';
import 'veri.dart';

typedef OzelGun = ({
  int gun,
  int ay,
  String ad,
  IconData ikon,
  Color renk,
  // Anma günlerinde süs ve kutlama olmaz.
  bool anma,
  String metin,
  List<String> sorular,
});

OzelGun _g(int gun, int ay, String ad, IconData ikon, Color renk, String metin,
        List<String> sorular,
        {bool anma = false}) =>
    (
      gun: gun,
      ay: ay,
      ad: ad,
      ikon: ikon,
      renk: renk,
      anma: anma,
      metin: metin,
      sorular: sorular
    );

/// Takvim sırasıyla; soru biçimi: soru|doğru|yanlış|yanlış|yanlış|açıklama
final ozelGunler = <OzelGun>[
  _g(12, 3, 'İstiklal Marşı’nın Kabulü', Icons.music_note, kBakir,
      '12 Mart 1921’de Mehmet Akif Ersoy’un şiiri Meclis’te millî marş olarak kabul edildi.', [
    'İstiklal Marşı’nın şairi kimdir?|Mehmet Akif Ersoy|Yunus Emre|Namık Kemal|Ziya Gökalp|Akif, para ödülünü bir hayır kurumuna bağışladı.',
    'İstiklal Marşı hangi yıl kabul edildi?|1921|1923|1919|1938|Kurtuluş Savaşı sürerken kabul edildi.',
    'İstiklal Marşı’nın bugünkü bestecisi kimdir?|Osman Zeki Üngör|Itri|Dede Efendi|Âşık Veysel|Bu beste 1930’dan beri çalınıyor.',
  ]),
  _g(18, 3, 'Çanakkale Zaferi ve Şehitleri Anma', Icons.local_florist, kMurekkep,
      '18 Mart 1915’te Çanakkale Boğazı’nı geçmek isteyen donanma durduruldu. Bugün şehitlerimizi saygıyla anıyoruz.', [
    'Boğaz’a mayın döşeyen gemi hangisidir?|Nusret|Bandırma|Yavuz|Ertuğrul|Mayınlar deniz zaferinde büyük rol oynadı.',
    'Çanakkale Deniz Zaferi hangi yıldadır?|1915|1920|1923|1910|Kara savaşları nisanda başladı.',
    'Çanakkale hangi iki denizin arasındadır?|Ege ve Marmara|Karadeniz ve Ege|Akdeniz ve Karadeniz|Marmara ve Karadeniz|Boğaz Ege’yi Marmara’ya bağlar.',
  ], anma: true),
  _g(23, 4, 'Ulusal Egemenlik ve Çocuk Bayramı', Icons.celebration, kBakir,
      '23 Nisan 1920’de Meclis açıldı. Atatürk bu günü çocuklara armağan etti. Bayramın kutlu olsun!', [
    '23 Nisan 1920’de ne oldu?|Meclis açıldı|Cumhuriyet ilan edildi|İstanbul fethedildi|Harfler değişti|Türkiye Büyük Millet Meclisi Ankara’da açıldı.',
    '23 Nisan kime armağan edildi?|Çocuklara|Gençlere|Öğretmenlere|Denizcilere|Atatürk çocukları geleceğin sahibi olarak gördü.',
    'Egemenliğin millete ait olması ne demektir?|Kararları milletin seçtiklerinin vermesi|Tek kişinin karar vermesi|Kimsenin karar vermemesi|Komşu ülkenin karar vermesi|Milletvekillerini halk seçer.',
  ]),
  _g(18, 5, 'Müzeler Günü', Icons.account_balance, kYesil,
      '18 Mayıs bütün dünyada Müzeler Günü’dür. Bugün bir müze gez, pasaportuna damga bas!', [
    'Müzelerde ne sergilenir?|Tarih ve sanat eserleri|Yalnızca oyuncak|Yalnızca araba|Yiyecekler|Müzeler ortak mirasımızı korur.',
    'Zeugma mozaikleri hangi şehirdedir?|Gaziantep|İzmir|Rize|Edirne|En ünlüsü Çingene Kızı mozaiğidir.',
    'Müzede eserlere neden dokunulmaz?|Zarar görmesin diye|Soğuk oldukları için|Yeni oldukları için|Pahalı bilet olduğu için|Eldeki yağ ve nem eserleri yıpratır.',
  ]),
  _g(19, 5, 'Atatürk’ü Anma, Gençlik ve Spor Bayramı', Icons.directions_run, kBakir,
      '19 Mayıs 1919’da Mustafa Kemal Samsun’a çıktı. Bu gün gençlere armağan edildi.', [
    'Mustafa Kemal Samsun’a hangi vapurla gitti?|Bandırma|Nusret|Savarona|Titanik|Yolculuk üç gün sürdü.',
    '19 Mayıs kime armağan edildi?|Gençlere|Çocuklara|Çiftçilere|Gezginlere|Spor gösterileriyle kutlanır.',
    'Samsun hangi denizin kıyısındadır?|Karadeniz|Ege|Akdeniz|Marmara|Bandırma Vapuru Karadeniz’den geçti.',
  ]),
  _g(29, 5, 'İstanbul’un Fethi', Icons.fort, kMor,
      '29 Mayıs 1453’te II. Mehmed İstanbul’u fethetti ve Fatih unvanıyla anıldı.', [
    'İstanbul’u kim fethetti?|Fatih Sultan Mehmet|Kanuni|Yavuz|Osman Gazi|O sırada 21 yaşındaydı.',
    'Gemiler Haliç’e nasıl indirildi?|Karadan yürütülerek|Tünelden|Havadan|Köprüden|Yağlanmış kızaklar kullanıldı.',
    'Fetihten önce Boğaz’da yapılan hisar hangisidir?|Rumeli Hisarı|Van Kalesi|Bodrum Kalesi|Kars Kalesi|Boğaz geçişini denetlemek için yapıldı.',
  ]),
  _g(26, 8, 'Malazgirt Zaferi', Icons.shield, kYesil,
      '26 Ağustos 1071’de Sultan Alp Arslan Malazgirt’te zafer kazandı.', [
    'Malazgirt Zaferi’ni kim kazandı?|Alp Arslan|Fatih|Bilge Kağan|Orhan Gazi|Selçuklu ordusunun başındaydı.',
    'Malazgirt hangi ilimizdedir?|Muş|Konya|Bursa|Sivas|Bugün Muş’un ilçesidir.',
    'Selçuklu ordusunun ünlü taktiği hangisidir?|Hilal taktiği|Siper savaşı|Mayın döşeme|Hava saldırısı|Geri çekilir gibi yapıp çevreleme yöntemidir.',
  ]),
  _g(30, 8, 'Zafer Bayramı', Icons.military_tech, kBakir,
      '30 Ağustos 1922’de Başkomutanlık Meydan Muharebesi kazanıldı. Zafer Bayramımız kutlu olsun!', [
    '30 Ağustos’ta hangi zafer kutlanır?|Büyük Taarruz’un zaferi|Malazgirt|Çanakkale|Preveze|Başkomutanlık Meydan Muharebesi’yle kazanıldı.',
    'Büyük Taarruz nereden yönetildi?|Kocatepe|Conkbayırı|Uludağ|Erciyes|Afyonkarahisar’dadır.',
    'Taarruzun başkomutanı kimdir?|Mustafa Kemal Paşa|Kazım Karabekir|Enver Paşa|Osman Paşa|“Ordular, ilk hedefiniz Akdeniz’dir” emrini verdi.',
  ]),
  _g(29, 10, 'Cumhuriyet Bayramı', Icons.flag, kBakir,
      '29 Ekim 1923’te Cumhuriyet ilan edildi. Cumhuriyet Bayramımız kutlu olsun!', [
    'Cumhuriyet hangi yıl ilan edildi?|1923|1920|1938|1453|29 Ekim 1923’te ilan edildi.',
    'İlk cumhurbaşkanımız kimdir?|Mustafa Kemal Atatürk|İsmet İnönü|Celal Bayar|Fevzi Çakmak|Meclis oyuyla seçildi.',
    'Cumhuriyetin en önemli özelliği nedir?|Yöneticilerin seçilmesi|Yönetimin babadan oğula geçmesi|Seçimin olmaması|Meclisin olmaması|Halk yöneticilerini seçer.',
  ]),
  _g(10, 11, 'Atatürk’ü Anma Günü', Icons.local_florist, kMurekkep,
      'Mustafa Kemal Atatürk 10 Kasım 1938’de, saat dokuzu beş geçe aramızdan ayrıldı. Onu saygı ve özlemle anıyoruz.', [
    'Atatürk nerede vefat etti?|Dolmabahçe Sarayı|Topkapı Sarayı|Çankaya Köşkü|Selanik|İstanbul’daki saray bugün müzedir.',
    'Atatürk’ün anıt mezarı hangisidir?|Anıtkabir|Nemrut|Selimiye|Zafer Anıtı|1953’te naaşı buraya getirildi.',
    'Atatürk’ün Kurtuluş Savaşı’nı anlattığı eseri hangisidir?|Nutuk|Seyahatname|Safahat|Mesnevi|1927’de okudu.',
  ], anma: true),
  _g(24, 11, 'Öğretmenler Günü', Icons.school, kYesil,
      '24 Kasım 1928’de Atatürk’e Başöğretmenlik unvanı verildi. Öğretmenine teşekkür etmeyi unutma!', [
    '24 Kasım hangi gündür?|Öğretmenler Günü|Müzeler Günü|Çocuk Bayramı|Zafer Bayramı|1981’den beri kutlanır.',
    'Başöğretmen unvanı kime verildi?|Atatürk|Fatih|Mimar Sinan|Mehmet Akif|Yeni harfleri halka kendisi de tanıttı.',
    'Yetişkinlere okuma yazma öğreten kurum hangisiydi?|Millet Mektepleri|Enderun|Tersane|Rasathane|1928’de kuruldu.',
  ]),
];

String ozelAnahtar(OzelGun g) => 'ozel-${g.ay}-${g.gun}';

OzelGun? ozelGun(DateTime t) {
  for (final g in ozelGunler) {
    if (g.gun == t.day && g.ay == t.month) return g;
  }
  return null;
}

/// Özel güne kaç gün kaldığı (bugünse 0).
int kalanGun(OzelGun g, DateTime t) {
  final bugun = DateTime.utc(t.year, t.month, t.day);
  final buYil = DateTime.utc(t.year, g.ay, g.gun);
  final hedef =
      buYil.isBefore(bugun) ? DateTime.utc(t.year + 1, g.ay, g.gun) : buYil;
  return hedef.difference(bugun).inDays;
}

/// Ana sayfanın üstünde yalnızca o gün görünen kart.
class OzelGunKarti extends StatelessWidget {
  const OzelGunKarti(this.gun, {super.key});
  final OzelGun gun;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Material(
            color: gun.renk,
            child: InkWell(
              onTap: () => git(context, OzelGunSayfasi(gun: gun)),
              child: Column(children: [
                if (!gun.anma)
                  const SizedBox(
                      height: 26,
                      width: double.infinity,
                      child: CustomPaint(painter: _Flamalar())),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(children: [
                    Icon(gun.ikon, size: 44, color: Colors.white),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(gun.ad,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900)),
                            const SizedBox(height: 4),
                            Text(
                                gun.anma
                                    ? 'Bugün saygıyla anıyoruz'
                                    : 'Bugüne özel görev • +30 puan',
                                style: const TextStyle(color: Colors.white)),
                          ]),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ]),
                ),
              ]),
            ),
          ),
        ),
      );
}

/// İpe dizilmiş küçük bayram flamaları.
class _Flamalar extends CustomPainter {
  const _Flamalar();

  @override
  void paint(Canvas c, Size size) {
    const renkler = [Colors.white, kAltin];
    const en = 22.0;
    final adet = (size.width / en).ceil();
    for (var i = 0; i < adet; i++) {
      final x = i * en;
      final y = 3 + 4 * sin(i * pi / 5).abs();
      c.drawPath(
          Path()
            ..moveTo(x + 2, y)
            ..lineTo(x + en - 2, y)
            ..lineTo(x + en / 2, y + 16)
            ..close(),
          Paint()..color = renkler[i % 2]);
    }
  }

  @override
  bool shouldRepaint(covariant _Flamalar eski) => false;
}

class OzelGunSayfasi extends StatelessWidget {
  const OzelGunSayfasi({super.key, required this.gun});
  final OzelGun gun;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final bugun = ozelGun(DateTime.now()) == gun;
    final rozet = d.yildiz(ozelAnahtar(gun)) > 0;
    return oyunSayfasi('Özel Gün', [
      DetayBasligi(
          ikon: gun.ikon,
          renk: gun.renk,
          baslik: gun.ad,
          alt: '${gun.gun} ${aylar[gun.ay - 1]}'),
      Kart(
          child: Text(gun.metin,
              style: const TextStyle(fontSize: 17, height: 1.5))),
      Kart(
          renk: kVurgu,
          child: Text(
              rozet
                  ? 'Bu günün rozetini kazandın!'
                  : bugun
                      ? 'Üç soruyu da bil, +30 puan ve bugünün rozetini kazan.'
                      : 'Soruları şimdi çözebilirsin. Rozet ve +30 puan '
                          '${gun.gun} ${aylar[gun.ay - 1]} günü kazanılır.',
              textAlign: TextAlign.center)),
      FilledButton(
        onPressed: () => git(
          context,
          SoruTuru(
            baslik: gun.ad,
            sorular: [
              for (final s in gun.sorular)
                (
                  satir: s.substring(0, s.lastIndexOf('|')),
                  cag: null,
                  aciklama: s.substring(s.lastIndexOf('|') + 1)
                )
            ],
            bitti: (c) {
              if (!bugun || c.contains(false) || rozet) return;
              d
                ..yildizKaydet(ozelAnahtar(gun), 1)
                ..puanEkle(30);
            },
            sonuc: (context, c) => [
              Sonuc('${c.where((x) => x).length} / ${c.length} doğru',
                  ikon: gun.ikon, basari: !gun.anma && !c.contains(false)),
              FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Güne dön')),
            ],
          ),
        ),
        child: const Text('Soruları çöz'),
      ),
    ]);
  }
}

class OzelGunlerSayfasi extends StatelessWidget {
  const OzelGunlerSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final t = DateTime.now();
    final sirali = [...ozelGunler]
      ..sort((a, b) => kalanGun(a, t).compareTo(kalanGun(b, t)));
    return oyunSayfasi('Özel Günler', [
      const Aciklama('Günü geldiğinde ana sayfada özel görev açılır.'),
      for (final g in sirali)
        Satir(
          baslik: g.ad,
          alt: '${g.gun} ${aylar[g.ay - 1]} • '
              '${kalanGun(g, t) == 0 ? 'bugün!' : '${kalanGun(g, t)} gün kaldı'}',
          ikon: g.ikon,
          renk: g.renk,
          son: d.yildiz(ozelAnahtar(g)) > 0
              ? const Icon(Icons.verified, color: kYesil)
              : null,
          onTap: () => git(context, OzelGunSayfasi(gun: g)),
        ),
    ]);
  }
}
