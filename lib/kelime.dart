import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';

typedef Sozcuk = (String, String, String);

const seviyeler = ['Kolay', 'Orta', 'Zor'];

/// Kademeye göre üç etabın kelime zorluğu ve fazladan harf sayısı.
const kelimeEtaplari = [
  [0, 0, 1],
  [0, 1, 2],
  [1, 2, 2],
];
const sasirtmaca = [
  [0, 0, 0],
  [0, 2, 4],
  [2, 4, 6],
];

/// (kelime, ipucu, bilgi) listeleri: kolay, orta, zor.
const sozcukler = <List<Sozcuk>>[
 [
  ('MÜZE', 'Tarihî eserlerin sergilendiği yer', '18 Mayıs Dünya Müzeler Günü’dür.'),
  ('KALE', 'Surlarla korunan yapı', 'Kaleler çoğu kez yolu gören yüksek yerlere yapılırdı.'),
  ('KAZI', 'Arkeologların toprak altında yaptığı çalışma', 'Arkeologlar her buluntunun yerini tek tek kaydeder.'),
  ('OTAĞ', 'Hükümdarın büyük çadırı', 'Otağlar sefer sırasında yönetim yeri gibi de kullanılırdı.'),
  ('ELÇİ', 'Devletini başka ülkede temsil eder', 'Elçilerin yazdığı raporlar bugün tarihçilere kaynak olur.'),
  ('KUBBE', 'Selimiye’nin en dikkat çekici bölümü', 'Selimiye’nin kubbesi 31 metreyi aşan genişliktedir.'),
  ('SİNAN', 'Selimiye’nin mimarı', 'Sinan, Selimiye’yi ustalık eseri saymıştır.'),
  ('KÖPRÜ', 'İki yakayı birleştirir', 'Edirne ve çevresinde pek çok tarihî taş köprü vardır.'),
  ('ÇARŞI', 'Dükkânların toplandığı yer', 'İstanbul’daki Kapalıçarşı yüzyıllardır ticaret merkezidir.'),
  ('SİKKE', 'Eski madeni para', 'İlk sikkelerden bazılarını Lidyalılar bastı.'),
  ('VEZİR', 'Hükümdarın en yakın yardımcılarından', 'Nizamülmülk, Selçukluların ünlü veziridir.'),
  ('YAZIT', 'Taşa kazınmış yazı', 'Orhun Yazıtları Moğolistan’dadır.'),
 ],
 [
  ('MİNARE', 'Camide ezan okunan ince uzun yapı', 'Selimiye’nin dört minaresi vardır.'),
  ('HİSAR', 'Küçük kale', 'Rumeli Hisarı 1452’de yapıldı.'),
  ('KÜMBET', 'Selçukluların kubbeli anıt mezarı', 'Erzurum’daki Üç Kümbetler tanınmış örneklerdir.'),
  ('TABLET', 'Sümerlerin üzerine yazı yazdığı kil parça', 'Yazı yaş kile yazılır, sonra kil kurutulurdu.'),
  ('KERVAN', 'İpek Yolu’nda birlikte yol alan topluluk', 'Kervanlar geceleri kervansaraylarda konaklardı.'),
  ('FERMAN', 'Padişahın yazılı buyruğu', 'Fermanların başında padişahın tuğrası bulunurdu.'),
  ('HARİTA', 'Piri Reis’in ünlü çalışması', 'Piri Reis ilk dünya haritasını 1513’te çizdi.'),
  ('MECLİS', '1920’de Ankara’da açıldı', 'Meclis 23 Nisan 1920’de açıldı.'),
  ('TAKVİM', 'Günleri ve yılları gösterir', 'Eski Türkler On İki Hayvanlı Takvim kullandı.'),
  ('DESTAN', 'Kahramanlıkları anlatan uzun anlatı', 'Oğuz Kağan Destanı en bilinen Türk destanlarındandır.'),
  ('SEYYAH', 'Gezgin', 'Evliya Çelebi Seyahatname’nin yazarıdır.'),
  ('PUSULA', 'Yön bulmaya yarar', 'Pusulanın ilk örnekleri Çin’de kullanıldı.'),
  ('MATBAA', 'Kitap basılan yer', 'İbrahim Müteferrika 1727’de matbaa kurmak için izin aldı.'),
  ('MOZAİK', 'Küçük renkli taşlardan yapılan resim', 'Gaziantep’teki Zeugma Mozaik Müzesi çok ünlüdür.'),
  ('SULTAN', 'Selçuklu ve Osmanlı hükümdarı', 'Alp Arslan, Büyük Selçuklu sultanıdır.'),
 ],
 [
  ('HİYEROGLİF', 'Eski Mısır’ın resimli yazısı', 'Rosetta Taşı bu yazının çözülmesine yardım etti.'),
  ('KERVANSARAY', 'Yolcuların ve develerin konakladığı yapı', 'Selçuklular ticaret yollarına pek çok kervansaray yaptı.'),
  ('KİTABE', 'Yapının kapısındaki tanıtma yazısı', 'Kitabeden yapının ne zaman yapıldığı öğrenilebilir.'),
  ('ARKEOLOJİ', 'Geçmişi kalıntılardan inceleyen bilim', 'Göbeklitepe arkeolojinin en önemli keşiflerindendir.'),
  ('RASATHANE', 'Gökyüzünün gözlendiği yer', 'Takiyüddin 16. yüzyılda İstanbul’da rasathane kurdu.'),
  ('TERSANE', 'Gemilerin yapıldığı yer', 'Haliç kıyısındaki tersane Osmanlı donanmasının merkeziydi.'),
  ('MEDRESE', 'Eskiden yüksek öğrenim verilen okul', 'Ali Kuşçu İstanbul’da medresede ders verdi.'),
  ('KÜTÜPHANE', 'Kitapların saklanıp okunduğu yer', 'Ninova’daki kütüphanede binlerce tablet bulundu.'),
  ('ANTLAŞMA', 'Devletlerin imzaladığı barış belgesi', 'Kadeş Antlaşması bilinen en eski yazılı antlaşmalardandır.'),
  ('HÜKÜMDAR', 'Bir devleti yöneten kişi', 'Kağan, sultan ve padişah hükümdar unvanlarıdır.'),
  ('CUMHURİYET', 'Halkın yöneticisini seçtiği yönetim', 'Türkiye’de 29 Ekim 1923’te ilan edildi.'),
  ('ANITKABİR', 'Atatürk’ün Ankara’daki anıt mezarı', 'Yapımı 1944’te başladı, 1953’te tamamlandı.'),
 ],
];

/// Tema adı → o temanın kelimeleri; boş küme bütün kelimeler demektir.
const kelimeTemalari = <String, Set<String>>{
  'Karışık': {},
  'Yapılar': {
    'KALE', 'KÖPRÜ', 'KUBBE', 'ÇARŞI', 'OTAĞ', 'MÜZE',
    'MİNARE', 'HİSAR', 'KÜMBET',
    'KERVANSARAY', 'TERSANE', 'MEDRESE', 'RASATHANE', 'ANITKABİR',
  },
  'Devlet': {
    'ELÇİ', 'VEZİR', 'OTAĞ', 'SİKKE',
    'FERMAN', 'MECLİS', 'SULTAN',
    'ANTLAŞMA', 'HÜKÜMDAR', 'CUMHURİYET',
  },
  'Bilim ve yazı': {
    'YAZIT', 'KAZI', 'MÜZE',
    'TABLET', 'HARİTA', 'PUSULA', 'MATBAA', 'TAKVİM', 'DESTAN',
    'HİYEROGLİF', 'ARKEOLOJİ', 'RASATHANE', 'KÜTÜPHANE', 'KİTABE',
  },
};

/// Dokuz harfli gizli kelimeler; her doğru cevap bir harfini açar.
const sifreler = [
  ('MALAZGİRT', '1071’de Anadolu’nun kapısını açan zafer'),
  ('SEMERKANT', 'Uluğ Bey’in gözlemevi kurduğu şehir'),
  ('ÇANAKKALE', '1915’te geçilemeyen boğaz'),
  ('KAPADOKYA', 'Peribacaları ve yer altı şehirleriyle ünlü bölge'),
];

class KelimeOyunu extends StatefulWidget {
  const KelimeOyunu({super.key});

  @override
  State<KelimeOyunu> createState() => _KelimeOyunuState();
}

class _KelimeOyunuState extends State<KelimeOyunu> {
  static const _adet = 3; // her seviyeden kelime sayısı
  static const _alfabe = 'ABCÇDEFGĞHIİJKLMNOÖPRSŞTUÜVYZ';
  final rastgele = Random();
  String? tema;
  int kademe = 1;
  late List<Sozcuk> tur;
  late List<String> harfler;
  late (String, String) sifre;
  late List<int> acilis;
  final sure = Stopwatch();
  String? tahmin;
  final secilen = <int>[];
  final bulunanlar = <Sozcuk>[];
  int no = 0, can = 3, joker = 3, seri = 0, puan = 0, kazanc = 0;
  int kilit = 0; // joker ile açılan baştaki harfler
  bool cozuldu = false, yanlis = false, bitti = false, hizli = false;

  void yeniTur(String ad) {
    tema = ad;
    final secim = kelimeTemalari[ad]!;
    kademe = Kapsam.of(context).kademe;
    tur = [];
    for (final i in kelimeEtaplari[kademe]) {
      final havuz = sozcukler[i].where((s) => !tur.contains(s)).toList()
        ..shuffle();
      bool uygun(Sozcuk s) => secim.isEmpty || secim.contains(s.$1);
      // Temada yeterli kelime kalmazsa genel havuzdan tamamlanır.
      tur.addAll([
        ...havuz.where(uygun),
        ...havuz.where((s) => !uygun(s)),
      ].take(_adet));
    }
    sifre = sifreler[rastgele.nextInt(sifreler.length)];
    acilis = List.generate(sifre.$1.length, (i) => i)..shuffle();
    tahmin = null;
    no = 0;
    can = 3;
    joker = 3;
    seri = 0;
    puan = 0;
    bitti = false;
    bulunanlar.clear();
    hazirla();
  }

  String get kelime => tur[no].$1;
  int get seviye => kelimeEtaplari[kademe][no ~/ _adet];
  String get yazilan => secilen.map((i) => harfler[i]).join();

  void hazirla() {
    secilen.clear();
    kilit = 0;
    cozuldu = false;
    yanlis = false;
    sure
      ..reset()
      ..start();
    harfler = [
      ...kelime.split(''),
      for (var i = 0; i < sasirtmaca[kademe][no ~/ _adet]; i++)
        _alfabe[rastgele.nextInt(_alfabe.length)],
    ]..shuffle();
  }

  void sec(int i) {
    setState(() {
      yanlis = false;
      secilen.add(i);
    });
    denetle();
  }

  void denetle() {
    if (secilen.length < kelime.length) return;
    final dogru = yazilan == kelime;
    cevapSesi(context, dogru);
    setState(() {
      if (dogru) {
        cozuldu = true;
        seri++;
        hizli = sure.elapsed.inSeconds < 15;
        kazanc = 10 + seviye * 5 + min(seri - 1, 5) * 2 + (hizli ? 5 : 0);
        puan += kazanc;
        bulunanlar.add(tur[no]);
        Kapsam.of(context).puanEkle(kazanc);
      } else {
        yanlis = true;
        seri = 0;
        can--;
        secilen.removeRange(kilit, secilen.length);
        if (can == 0) bitti = true;
      }
    });
    if (bitti) kaydet();
  }

  int get yildiz => bulunanlar.length >= tur.length
      ? 3
      : bulunanlar.length >= 6
          ? 2
          : bulunanlar.length >= 3
              ? 1
              : 0;

  void kaydet() => Kapsam.of(context)
    ..yildizKaydet('kelime', yildiz)
    ..yildizKaydet('kelime-rekor', puan);

  void tahminEt(String cevap) {
    final dogru = cevap == sifre.$1;
    cevapSesi(context, dogru);
    setState(() {
      tahmin = cevap;
      if (dogru) {
        puan += 30;
        Kapsam.of(context)
          ..puanEkle(30)
          ..yildizKaydet('kelime-rekor', puan);
      }
    });
  }

  Widget sifreKutulari() {
    final acik = acilis.take(bulunanlar.length).toSet();
    return Wrap(alignment: WrapAlignment.center, spacing: 3, children: [
      for (var i = 0; i < sifre.$1.length; i++)
        Container(
          width: 26,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: kAltin.withValues(alpha: acik.contains(i) ? 0.35 : 0.08),
              borderRadius: BorderRadius.circular(6)),
          child: Text(acik.contains(i) || tahmin != null ? sifre.$1[i] : '?',
              style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
    ]);
  }

  void harfAc() {
    setState(() {
      joker--;
      var dogru = 0;
      while (dogru < secilen.length && harfler[secilen[dogru]] == kelime[dogru]) {
        dogru++;
      }
      secilen.removeRange(dogru, secilen.length);
      for (var i = 0; i < harfler.length; i++) {
        if (!secilen.contains(i) && harfler[i] == kelime[dogru]) {
          secilen.add(i);
          break;
        }
      }
      kilit = secilen.length;
      yanlis = false;
    });
    denetle();
  }

  void sonraki() => setState(() {
        if (no == tur.length - 1) {
          bitti = true;
          kaydet();
        } else {
          no++;
          hazirla();
        }
      });

  Widget kutu(int i) {
    final dolu = i < secilen.length;
    final renk = cozuldu
        ? kYesil
        : yanlis
            ? kBakir
            : i < kilit
                ? kAltin
                : kMurekkep;
    return GestureDetector(
      onTap: dolu && !cozuldu && i >= kilit
          ? () => setState(() => secilen.removeRange(i, secilen.length))
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 34,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: renk.withValues(alpha: dolu || yanlis ? 0.18 : 0.04),
          border: Border.all(color: renk, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(dolu ? harfler[secilen[i]] : '',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
      ),
    );
  }

  Widget sayfa(List<Widget> cocuklar) => oyunSayfasi('Kelime Kur', cocuklar);

  @override
  Widget build(BuildContext context) {
    if (tema == null) {
      final d = Kapsam.of(context);
      return sayfa([
        const Aciklama('Temanı seç. 9 kelime, 3 can. Her doğru cevap gizli '
            'kelimenin bir harfini açar.'),
        for (final (ad, ikon, renk) in [
          ('Karışık', Icons.shuffle, kBakir),
          ('Yapılar', Icons.account_balance, kYesil),
          ('Devlet', Icons.gavel, kMurekkep),
          ('Bilim ve yazı', Icons.menu_book, kMor),
        ])
          Satir(
              baslik: ad,
              alt: ad == 'Karışık'
                  ? 'Bütün kelimelerden'
                  : '${kelimeTemalari[ad]!.length} kelimelik havuz',
              ikon: ikon,
              renk: renk,
              onTap: () => setState(() => yeniTur(ad))),
        Text(
            'Yıldız: ${d.yildiz('kelime')} / 3 • '
            'Rekor: ${d.yildiz('kelime-rekor')} puan',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w800)),
      ]);
    }
    if (bitti) {
      final hepsi = bulunanlar.length == tur.length;
      return sayfa([
        Sonuc('${bulunanlar.length} / ${tur.length} kelime • $puan puan',
            alt: hepsi
                ? 'Söz ustası!'
                : can == 0
                    ? 'Canların bitti, bir daha dene.'
                    : 'Güzel tur!',
            ikon: Icons.abc,
            basari: can > 0),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < 3; i++)
            Icon(i < yildiz ? Icons.star : Icons.star_border,
                color: kAltin, size: 32),
        ]),
        const SizedBox(height: 12),
        Kart(child: Text('Gizli kelime: ${sifre.$2}')),
        sifreKutulari(),
        const SizedBox(height: 8),
        if (tahmin == null)
          Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
            for (final s in sifreler)
              ActionChip(label: Text(s.$1), onPressed: () => tahminEt(s.$1)),
          ])
        else
          Text(
              tahmin == sifre.$1
                  ? 'Şifreyi çözdün, +30 puan!'
                  : 'Cevap: ${sifre.$1}',
              textAlign: TextAlign.center),
        const SizedBox(height: 12),
        for (final s in bulunanlar)
          Kart(child: Text('${s.$1}: ${s.$3}')),
        FilledButton(
            onPressed: () => setState(() => tema = null),
            child: const Text('Yeni tur')),
      ]);
    }
    return sayfa([
      OyunDurumu(
          sol: '${seviyeler[seviye]} • ${no + 1} / ${tur.length}',
          can: can,
          sag: seri > 1 ? '$puan puan • Seri $seri' : '$puan puan',
          oran: no / tur.length),
      sifreKutulari(),
      Text('Gizli kelime: ${sifre.$2}',
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      const SizedBox(height: 8),
      SoruKarti('İpucu: ${tur[no].$2}'),
      const SizedBox(height: 8),
      Wrap(
          alignment: WrapAlignment.center,
          spacing: 4,
          runSpacing: 4,
          children: [for (var i = 0; i < kelime.length; i++) kutu(i)]),
      const SizedBox(height: 16),
      if (cozuldu) ...[
        Text('Doğru, +$kazanc puan!${hizli ? ' (hız bonusu)' : ''}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900)),
        Kart(
            renk: kVurgu, child: Text('Biliyor muydun? ${tur[no].$3}')),
        FilledButton(
            onPressed: sonraki,
            child: Text(
                no == tur.length - 1 ? 'Sonucu gör' : 'Sonraki kelime')),
      ] else ...[
        if (yanlis)
          const Text('Olmadı, bir can gitti.', textAlign: TextAlign.center),
        Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < harfler.length; i++)
                ActionChip(
                  key: ValueKey('harf-$i'),
                  label: Text(harfler[i]),
                  onPressed: secilen.contains(i) ? null : () => sec(i),
                ),
            ]),
        const SizedBox(height: 12),
        Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
          TextButton.icon(
              onPressed: joker > 0 ? harfAc : null,
              icon: const Icon(Icons.lightbulb),
              label: Text('Harf aç ($joker)')),
          TextButton.icon(
              onPressed: () => setState(() => harfler = _karistir()),
              icon: const Icon(Icons.shuffle),
              label: const Text('Karıştır')),
          TextButton.icon(
              onPressed: () =>
                  setState(() => secilen.removeRange(kilit, secilen.length)),
              icon: const Icon(Icons.backspace),
              label: const Text('Temizle')),
        ]),
      ],
    ]);
  }

  /// Harfleri karıştırır; seçili kutular aynı harfleri göstermeye devam eder.
  List<String> _karistir() {
    final sira = List.generate(harfler.length, (i) => i)..shuffle();
    final yeni = [for (final i in sira) harfler[i]];
    for (var k = 0; k < secilen.length; k++) {
      secilen[k] = sira.indexOf(secilen[k]);
    }
    return yeni;
  }
}
