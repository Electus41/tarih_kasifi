import 'package:flutter/material.dart';
import 'ortak.dart';
import 'veri.dart';

typedef Ani = ({int yil, String bizde, String dunyada});

Ani _n(int yil, String bizde, String dunyada) =>
    (yil: yil, bizde: bizde, dunyada: dunyada);

/// Aynı dönemde burada ve dünyada olanlar; tarihler yaklaşıktır.
final serit = <Ani>[
  _n(-9600, 'Göbeklitepe’de taş sütunlar dikiliyor', 'Buzul Çağı sona eriyor'),
  _n(-3200, 'Anadolu’da Tunç Çağı yerleşimleri büyüyor', 'Sümerler yazıyı geliştiriyor'),
  _n(-1600, 'Hattuşa Hititlerin başkenti', 'Çin’de Shang hanedanı'),
  _n(-1274, 'Kadeş Savaşı', 'Mısır’da II. Ramses dönemi'),
  _n(-600, 'Lidya’da ilk madeni paralar', 'Yunan şehir devletleri gelişiyor'),
  _n(-209, 'Mete Han Asya Hun tahtında', 'Roma ile Kartaca savaşıyor'),
  _n(552, 'Göktürk Devleti kuruluyor', 'Doğu Roma’da Justinianus dönemi'),
  _n(732, 'Orhun’da Kül Tigin Yazıtı dikiliyor', 'Franklar Puvatya’da savaşıyor'),
  _n(1071, 'Malazgirt Zaferi', 'Normanlar İngiltere’yi yeni ele geçirmiş (1066)'),
  _n(1220, 'Alaeddin Keykubad Selçuklu tahtında', 'Cengiz Han’ın Moğol orduları genişliyor'),
  _n(1299, 'Osmanlı Beyliği’nin kuruluşu', 'Marco Polo’nun gezi anıları yayılıyor'),
  _n(1453, 'İstanbul’un Fethi', 'Yüz Yıl Savaşları bitiyor'),
  _n(1513, 'Piri Reis dünya haritasını çiziyor', 'Avrupa’da Rönesans; Leonardo çalışıyor'),
  _n(1575, 'Selimiye Camii ibadete açılıyor', 'İngiltere’de Shakespeare büyüyor'),
  _n(1632, 'Hezarfen’in uçuş denemesi anlatılıyor', 'Galileo Dünya’nın döndüğünü savunan kitabını yayımlıyor'),
  _n(1920, 'Büyük Millet Meclisi açılıyor', 'Milletler Cemiyeti kuruluyor'),
  _n(1973, 'Boğaziçi Köprüsü açılıyor', 'İnsan dört yıl önce Ay’a ayak basmış'),
];

class SeritSayfasi extends StatelessWidget {
  const SeritSayfasi({super.key});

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
          for (final a in serit) ...[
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
          ],
        ]),
      );
}
