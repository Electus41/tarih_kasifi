import 'package:flutter/material.dart';
import 'ortak.dart';
import 'veri.dart';

typedef Ani = ({int yil, String bizde, String dunyada});

Ani _n(int yil, String bizde, String dunyada) =>
    (yil: yil, bizde: bizde, dunyada: dunyada);

/// Aynı dönemde burada ve dünyada olanlar; tarihler yaklaşıktır.
final serit = <Ani>[
  _n(-9600, 'Göbeklitepe’de taş sütunlar dikiliyor', 'Buzul Çağı sona eriyor'),
  _n(-7000, 'Çatalhöyük’te bitişik evler', 'Bereketli Hilal’de tarım yayılıyor'),
  _n(-3200, 'Anadolu’da Tunç Çağı yerleşimleri büyüyor', 'Sümerler yazıyı geliştiriyor'),
  _n(-2500, 'Alacahöyük’te tunç eserler', 'Mısır’da büyük piramitler'),
  _n(-1600, 'Hattuşa Hititlerin başkenti', 'Çin’de Shang hanedanı'),
  _n(-1274, 'Kadeş Savaşı', 'Mısır’da II. Ramses dönemi'),
  _n(-750, 'Frigler Gordion’da güçleniyor', 'Roma’nın kuruluş yılı sayılır (753)'),
  _n(-600, 'Lidya’da ilk madeni paralar', 'Yunan şehir devletleri gelişiyor'),
  _n(-547, 'Lidya Pers egemenliğine giriyor', 'Çin’de Konfüçyüs yaşıyor'),
  _n(-334, 'İskender Anadolu’ya geçiyor', 'Yunan bilim ve felsefesi yayılıyor'),
  _n(-209, 'Mete Han Asya Hun tahtında', 'Roma ile Kartaca savaşıyor'),
  _n(-133, 'Bergama Krallığı Roma’ya bırakılıyor', 'İpek Yolu işlek hâle geliyor'),
  _n(330, 'Konstantinopolis başkent oluyor', 'Roma İmparatorluğu dönüşüyor'),
  _n(552, 'Göktürk Devleti kuruluyor', 'Doğu Roma’da Justinianus dönemi'),
  _n(732, 'Orhun’da Kül Tigin Yazıtı dikiliyor', 'Franklar Puvatya’da savaşıyor'),
  _n(751, 'Talas Savaşı; Türkler ve Araplar yakınlaşıyor', 'Kâğıt batıya yayılıyor'),
  _n(1040, 'Dandanakan: Büyük Selçuklu güçleniyor', 'Çin’de hareketli harflerle baskı deneniyor'),
  _n(1071, 'Malazgirt Zaferi', 'Normanlar İngiltere’yi yeni ele geçirmiş (1066)'),
  _n(1176, 'Miryokefalon Zaferi', 'Avrupa’da üniversiteler doğuyor'),
  _n(1220, 'Alaeddin Keykubad Selçuklu tahtında', 'Cengiz Han’ın Moğol orduları genişliyor'),
  _n(1299, 'Osmanlı Beyliği’nin kuruluşu', 'Marco Polo’nun gezi anıları yayılıyor'),
  _n(1326, 'Bursa alınıyor', 'İbn Battuta yollarda'),
  _n(1402, 'Ankara Savaşı', 'Çinli amiral Zheng He sefere çıkacak (1405)'),
  _n(1453, 'İstanbul’un Fethi', 'Yüz Yıl Savaşları bitiyor'),
  _n(1513, 'Piri Reis dünya haritasını çiziyor', 'Avrupa’da Rönesans; Leonardo çalışıyor'),
  _n(1517, 'Mısır Osmanlı’ya katılıyor', 'Luther’le Reform başlıyor'),
  _n(1575, 'Selimiye Camii ibadete açılıyor', 'İngiltere’de Shakespeare büyüyor'),
  _n(1632, 'Hezarfen’in uçuş denemesi anlatılıyor', 'Galileo Dünya’nın döndüğünü savunan kitabını yayımlıyor'),
  _n(1638, 'Kâtip Çelebi eserleri üzerinde çalışıyor', 'Japonya dışa kapanıyor'),
  _n(1699, 'Karlofça Antlaşması', 'Newton’un fizik kitabı okunuyor'),
  _n(1727, 'İbrahim Müteferrika matbaayı kuruyor', 'Avrupa’da Aydınlanma'),
  _n(1839, 'Tanzimat Fermanı', 'Fotoğraf duyuruluyor'),
  _n(1915, 'Çanakkale Savaşları', 'Birinci Dünya Savaşı sürüyor'),
  _n(1920, 'Büyük Millet Meclisi açılıyor', 'Milletler Cemiyeti kuruluyor'),
  _n(1928, 'Yeni Türk harfleri', 'Penisilin bulunuyor'),
  _n(1973, 'Boğaziçi Köprüsü açılıyor', 'İnsan dört yıl önce Ay’a ayak basmış'),
  _n(2015, 'Aziz Sancar Nobel alıyor', 'Akıllı telefonlar her yerde'),
];

class SeritSayfasi extends StatefulWidget {
  const SeritSayfasi({super.key});

  @override
  State<SeritSayfasi> createState() => _SeritSayfasiState();
}

class _SeritSayfasiState extends State<SeritSayfasi> {
  /// -1 bütün çağlar demektir.
  int cag = -1;

  static int cagi(int yil) => yil < 476
      ? 0
      : yil < 1453
          ? 1
          : yil < 1789
              ? 2
              : 3;

  Widget kutu(String ust, String yazi, Color renk) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: renk.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ust,
                style: TextStyle(
                    color: renk, fontSize: 11, fontWeight: FontWeight.w900)),
            const SizedBox(height: 3),
            Text(yazi, style: const TextStyle(fontSize: 13)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Zaman Şeridi')),
        body: Govde(cocuklar: [
          const Text('Aynı yıllarda burada ne oluyordu, dünyada ne oluyordu?',
              textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
            for (var i = -1; i < caglar.length; i++)
              ChoiceChip(
                  label: Text(i < 0 ? 'Hepsi' : caglar[i]),
                  selected: cag == i,
                  onSelected: (_) => setState(() => cag = i)),
          ]),
          for (final a in serit.where((a) => cag < 0 || cagi(a.yil) == cag))
            TweenAnimationBuilder<double>(
              key: ValueKey('$cag-${a.yil}'),
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOut,
              builder: (context, t, child) => Opacity(
                  opacity: t,
                  child: Transform.translate(
                      offset: Offset(0, 24 * (1 - t)), child: child)),
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.only(top: 14, bottom: 6),
                  child: Row(children: [
                    const Icon(Icons.circle, size: 12, color: kAltin),
                    const SizedBox(width: 8),
                    Text(yilYaz(a.yil),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w900)),
                  ]),
                ),
                IntrinsicHeight(
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        kutu('BİZDE', a.bizde, kBakir),
                        const SizedBox(width: 8),
                        kutu('DÜNYADA', a.dunyada, kYesil),
                      ]),
                ),
              ]),
            ),
        ]),
      );
}
