import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';

/// Her adımda ilk seçenek tarihte verilen karardır; ekranda karıştırılır.
typedef Adim = ({String durum, List<String> secenekler, String gercek});
typedef Senaryo = ({String ad, String kim, IconData ikon, List<Adim> adimlar});

Adim _a(String durum, List<String> secenekler, String gercek) =>
    (durum: durum, secenekler: secenekler, gercek: gercek);

/// İçerik yayından önce bir tarih öğretmenine kontrol ettirilmelidir.
final senaryolar = <Senaryo>[
  (ad: 'İstanbul kuşatması', kim: 'Sen Fatih’sin, yıl 1453', ikon: Icons.castle, adimlar: [
    _a('Haliç’in ağzı kalın bir zincirle kapalı. Donanman içeri giremiyor.',
        ['Gemileri karadan yürütürüm', 'Zinciri gemilerle zorlarım', 'Kuşatmayı kaldırırım'],
        'Fatih gemileri karadan Haliç’e indirdi. Savunma ikiye bölünmek zorunda kaldı.'),
    _a('Şehrin surları yüzyıllardır aşılamamış.',
        ['Büyük toplar döktürürüm', 'Yalnızca merdivenle saldırırım', 'Surların yıkılmasını beklerim'],
        'O güne kadar görülmemiş büyüklükte toplar döktürüldü ve surlarda gedikler açıldı.'),
    _a('Şehir alındı. Halkın inancı ve kurumları ne olacak?',
        ['Patrikhanenin sürmesine izin veririm', 'Bütün kiliseleri kapatırım', 'Şehri boşaltırım'],
        'Fatih Rum Ortodoks Patrikhanesi’nin sürmesine izin verdi ve şehri yeniden canlandırmaya çalıştı.'),
  ]),
  (ad: 'Malazgirt sabahı', kim: 'Sen Alp Arslan’sın, yıl 1071', ikon: Icons.shield, adimlar: [
    _a('Bizans İmparatoru büyük bir orduyla yaklaşıyor.',
        ['Önce barış teklif ederim', 'Gece habersiz geri dönerim', 'Konuşmadan saldırırım'],
        'Alp Arslan elçi gönderip barış önerdi. İmparator teklifi geri çevirdi.'),
    _a('Karşındaki ordu seninkinden kalabalık.',
        ['Geri çekiliyor gibi yapıp kuşatırım', 'Ortadan dümdüz hücum ederim', 'Bir kalede beklerim'],
        'Selçuklu atlıları geri çekiliyor gibi yaptı, sonra yanlardan kuşattı.'),
    _a('İmparator esir düştü. Ona ne yaparsın?',
        ['Saygı gösterip antlaşmayla bırakırım', 'Ömür boyu hapsederim', 'Onu cezalandırırım'],
        'Alp Arslan esir imparatora saygılı davrandı ve bir antlaşma sonrası serbest bıraktı.'),
  ]),
  (ad: 'Bozkırın töresi', kim: 'Sen Bilge Kağan’sın', ikon: Icons.landscape, adimlar: [
    _a('Komşu devlet tatlı sözler ve hediyelerle boyları kendine çekiyor.',
        ['Milletimi uyarır, birliği korurum', 'Hediyeler karşılığı bağlanırım', 'Olanları görmezden gelirim'],
        'Bilge Kağan yazıtlarda milletini tatlı sözlere ve yumuşak hediyelere aldanmaması için uyardı.'),
    _a('Aklında bir şehir kurup surlarla çevirmek var. Vezir Tonyukuk karşı çıkıyor.',
        ['Vezirimi dinler, vazgeçerim', 'Kimseyi dinlemeden surları yaptırırım', 'Veziri görevden alırım'],
        'Tonyukuk, gücün hareketli olmaktan geldiğini söyledi. Bilge Kağan onun öğüdüne uydu.'),
    _a('Yaşananlar gelecek kuşaklara nasıl ulaşacak?',
        ['Sözlerimi taşlara kazıtırım', 'Yalnızca ağızdan anlatılsın', 'Unutulmasında sakınca yok'],
        'Orhun Yazıtları dikildi ve sözler bugüne ulaştı.'),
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
            alt: '${senaryolar[i].kim} • ${d.yildiz('karar-$i')} / 3',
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
          const SizedBox(height: 16),
          FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Başka bir karar')),
        ] else ...[
          Text('${s.kim} • ${adim + 1} / ${s.adimlar.length}',
              style: const TextStyle(color: kSoluk)),
          const SizedBox(height: 8),
          Kart(
              renk: kMurekkep,
              child: Text(s.adimlar[adim].durum,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 18, height: 1.5))),
          for (final y in karisik[adim])
            Kart(
              renk: secim == y ? const Color(0xFFFFF1D6) : Colors.white,
              onTap: secim == null ? () => sec(y) : null,
              child: Text(y, textAlign: TextAlign.center),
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
