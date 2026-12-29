import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'oyun_veri.dart';
import 'veri.dart';
import 'cag_finali.dart';
import 'sahne_veri.dart';
import 'tekrar.dart';
import 'kademe_veri.dart';
import 'gorev_parcalari.dart';
import 'soru_veri.dart';

typedef Sual = ({String soru, String dogru, List<String> secenekler});

/// İlkokulda üç, diğer kademelerde dört seçenek gösterilir.
Sual sualCoz(String satir, int kademe, [Random? r]) {
  final p = satir.split('|');
  final yanlis = p.sublist(2)..shuffle(r);
  return (
    soru: p[0],
    dogru: p[1],
    secenekler: [p[1], ...yanlis.take(kademe == 0 ? 2 : 3)]..shuffle(r),
  );
}

Widget _yildizlar(int n, [double boyut = 20]) =>
    Row(mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < 3; i++)
        Icon(i < n ? Icons.star : Icons.star_border,
            color: kAltin, size: boyut),
    ]);

// ---------------- Zaman Yolculuğu ----------------

const _cagRenk = [kBakir, kMor, kYesil, kMurekkep];

class YolculukSayfasi extends StatelessWidget {
  const YolculukSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final toplam = [for (var i = 0; i < 12; i++) d.yildiz('$i')]
        .fold(0, (a, b) => a + b);
    return oyunSayfasi('Zaman Yolculuğu', [
      Ozet('$toplam / 36 yıldız topladın'),
      Kart(
        child: Column(children: [
          const Text('Hatıra çantan',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < duraklar.length; i++)
                  Tooltip(
                    message: d.yildiz('$i') > 0
                        ? duraklar[i].$4
                        : 'Bölüm ${i + 1} hatırası',
                    child: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: kAltin.withValues(
                              alpha: d.yildiz('$i') > 0 ? 0.3 : 0.08),
                          borderRadius: BorderRadius.circular(12)),
                      child: Text(d.yildiz('$i') > 0 ? duraklar[i].$3 : '?',
                          style: const TextStyle(fontSize: 20)),
                    ),
                  ),
              ]),
        ]),
      ),
      for (var c = 0; c < caglar.length; c++) ...[
        Baslik(caglar[c]),
        for (var b = 0; b < 3; b++) durak(context, d, c * 3 + b),
        FinalKarti(cag: c),
      ],
    ]);
  }

  Widget durak(BuildContext context, Durum d, int no) {
    final acik = no == 0 || d.yildiz('${no - 1}') > 0;
    final renk = acik ? _cagRenk[no ~/ 3] : kSoluk;
    // Duraklar sağa sola kayarak bir yol çizer.
    return Align(
      alignment: Alignment([-0.7, 0.0, 0.7][no % 3], 0),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(children: [
          IconButton.filled(
            tooltip: 'Bölüm ${no + 1}',
            style: IconButton.styleFrom(
                backgroundColor: renk,
                disabledBackgroundColor: renk.withValues(alpha: 0.35),
                fixedSize: const Size.square(64)),
            onPressed:
                acik ? () => git(context, BolumSayfasi(no: no)) : null,
            icon: Icon(acik ? Icons.rocket_launch : Icons.lock,
                color: Colors.white),
          ),
          Text(duraklar[no].$1,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          _yildizlar(d.yildiz('$no'), 16),
        ]),
      ),
    );
  }
}

class BolumSayfasi extends StatefulWidget {
  const BolumSayfasi({super.key, required this.no});
  final int no;

  @override
  State<BolumSayfasi> createState() => _BolumSayfasiState();
}

class _BolumSayfasiState extends State<BolumSayfasi> {
  List<Sual>? sualler;
  int no = 0, dogru = 0;
  String? secim;

  /// Önce karşılama, sonra sorular, en sonda zaman kapısı.
  bool basladi = false, kapi = false;

  List<Sual> hazirla() => [
        for (final s in cagHavuzu(Kapsam.of(context).kademe)[widget.no ~/ 3]
            .skip(widget.no % 3 * 6)
            .take(6))
          sualCoz(s, Kapsam.of(context).kademe),
      ]..shuffle();

  void sec(String y, Sual s) {
    final d = Kapsam.of(context);
    setState(() {
      secim = y;
      if (y == s.dogru) dogru++;
    });
    cevapSesi(context, y == s.dogru);
    sualKaydet(context, s, y == s.dogru, cag: widget.no ~/ 3);
    if (y == s.dogru) d.puanEkle(5);
  }

  void ileri() {
    setState(() {
      no++;
      secim = null;
    });
    if (no == sualler!.length) {
      Kapsam.of(context).yildizKaydet('${widget.no}', max(0, dogru - 3));
      // Kapı yalnızca bölümü geçenlere açılır.
      kapi = dogru > 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final liste = sualler ??= hazirla();
    final baslik = 'Bölüm ${widget.no + 1}';
    final (ad, karsilama, simge, hatira) = duraklar[widget.no];
    if (!basladi) {
      return oyunSayfasi(baslik, [
        DetayBasligi(
            ikon: Icons.rocket_launch,
            renk: _cagRenk[widget.no ~/ 3],
            baslik: ad,
            alt: caglar[widget.no ~/ 3]),
        Kart(
            child: Text(karsilama,
                style: const TextStyle(fontSize: 17, height: 1.5))),
        const Kart(
            renk: kVurgu,
            child: Text(
                '6 soru seni bekliyor. En az 4 doğruyla zaman kapısı açılır, '
                'kapıyı geçince +10 puan kazanırsın.')),
        FilledButton(
            onPressed: () => setState(() => basladi = true),
            child: const Text('Keşfe başla')),
      ]);
    }
    if (no >= liste.length && kapi) {
      return oyunSayfasi(baslik, [
        const OyunDurumu(sol: 'Zaman kapısı', sag: '+10 puan'),
        SiralaGorevi(
            cag: widget.no ~/ 3,
            bitti: () {
              Kapsam.of(context).puanEkle(10);
              setState(() => kapi = false);
            }),
      ]);
    }
    if (no >= liste.length) {
      final y = max(0, dogru - 3);
      return oyunSayfasi(baslik, [
        Sonuc(
            y == 0
                ? '$dogru / 6 doğru. Geçmek için 4 doğru gerekiyor.'
                : '$dogru / 6 doğru. Sıradaki durak açıldı!',
            ikon: Icons.rocket_launch,
            basari: y > 0),
        Center(child: _yildizlar(y, 48)),
        const SizedBox(height: 18),
        if (y > 0)
          Kart(
              renk: kVurgu,
              child: Text('$simge  Hatıran: $hatira',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w800))),
        FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Haritaya dön')),
        const SizedBox(height: 10),
        OutlinedButton(
            onPressed: () => setState(() {
                  sualler = null;
                  no = dogru = 0;
                  secim = null;
                }),
            child: const Text('Tekrar oyna')),
      ]);
    }
    final s = liste[no];
    return oyunSayfasi(baslik, [
      OyunDurumu(
          sol: 'Soru ${no + 1} / ${liste.length}',
          sag: '$dogru doğru',
          oran: no / liste.length,
          renk: _cagRenk[widget.no ~/ 3]),
      SoruKarti(s.soru),
      for (final y in s.secenekler)
        Secenek(y,
            sonuc: isaret(y, secim, s.dogru),
            onTap: secim != null ? null : () => sec(y, s)),
      if (secim != null)
        FilledButton(onPressed: ileri, child: const Text('Devam et')),
    ]);
  }
}

// ---------------- Tarih Dedektifi ----------------

class DedektifOyunu extends StatefulWidget {
  const DedektifOyunu({super.key});

  @override
  State<DedektifOyunu> createState() => _DedektifOyunuState();
}

class _DedektifOyunuState extends State<DedektifOyunu> {
  late final sira = [
    for (final d in _kademe == 0
        ? kolayDosyalar
        : [...dosyalar, if (_kademe == 2) ...zorDosyalar])
      d.split('|')
  ]..shuffle();
  int no = 0;
  String? secim;

  int get _kademe => Kapsam.of(context).kademe;

  /// İlkokulda iki ipucu açık başlar.
  int get ilkIpucu => _kademe == 0 ? 2 : 1;
  late int ipucu = ilkIpucu;
  late List<String> secenekler = sec();

  /// Beş dosyalık soruşturmanın toplamı.
  static const tur = 5;
  int cozulen = 0, toplam = 0;
  bool rapor = false;

  List<String> get dosya => sira[no % sira.length];
  int get deger => (5 - ipucu) * 10;

  List<String> sec() {
    final ayni = [
      for (final d in sira)
        if (d[0] == dosya[0] && d[1] != dosya[1]) d[1]
    ]..shuffle();
    return [dosya[1], ...ayni.take(_kademe == 0 ? 2 : 3)]..shuffle();
  }

  @override
  Widget build(BuildContext context) {
    final bildi = secim == dosya[1];
    if (rapor) {
      return oyunSayfasi('Tarih Dedektifi', [
        Sonuc('$cozulen / $tur dosya çözüldü\n+$toplam puan',
            alt: cozulen == tur
                ? 'Unvan: Başdedektif'
                : cozulen >= 3
                    ? 'Unvan: Usta iz sürücü'
                    : 'Unvan: Stajyer dedektif',
            ikon: Icons.local_police,
            basari: cozulen >= 3),
        FilledButton(
            onPressed: () => setState(() {
                  rapor = false;
                  cozulen = toplam = 0;
                  no++;
                  ipucu = ilkIpucu;
                  secim = null;
                  secenekler = sec();
                }),
            child: const Text('Yeni soruşturma')),
      ]);
    }
    return oyunSayfasi('Tarih Dedektifi', [
      OyunDurumu(
          sol: 'Dosya ${no % tur + 1} / $tur',
          sag: '$deger puan',
          oran: (no % tur) / tur),
      SoruKarti('Bu ${dosya[0] == 'kişi' ? 'kim' : 'ne'}?'),
      for (var i = 0; i < ipucu; i++)
        Kart(child: Text('${i + 1}. ipucu: ${dosya[i + 2]}')),
      if (secim == null && ipucu < 4)
        TextButton.icon(
          onPressed: () => setState(() => ipucu++),
          icon: const Icon(Icons.lightbulb_outline),
          label: const Text('Bir ipucu daha (puan azalır)'),
        ),
      for (final y in secenekler)
        Secenek(y,
            sonuc: isaret(y, secim, dosya[1]),
            onTap: secim != null
                ? null
                : () {
                    cevapSesi(context, y == dosya[1]);
                    if (y == dosya[1]) {
                      Kapsam.of(context).puanEkle(deger);
                      cozulen++;
                      toplam += deger;
                    }
                    setState(() => secim = y);
                  }),
      if (secim != null) ...[
        Text(bildi ? 'Dosya çözüldü, +$deger puan!' : 'Bu kez olmadı.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        FilledButton(
            onPressed: () => setState(() {
                  if (no % tur == tur - 1) {
                    rapor = true;
                    return;
                  }
                  no++;
                  ipucu = ilkIpucu;
                  secim = null;
                  secenekler = sec();
                }),
            child:
                Text(no % tur == tur - 1 ? 'Raporu gör' : 'Yeni dosya')),
      ],
    ]);
  }
}

// ---------------- Kronoloji Kartları ----------------

typedef Kartim = ({int yil, String ad});

List<Kartim> kronolojiDestesi([Random? r, int kademe = 1]) => [
      for (final o in olaylar)
        if (kademe > 0 || kolayOlaylar.contains(o.baslik))
          (yil: o.yil, ad: o.baslik),
    ]..shuffle(r);

/// [kart], sıralı [dizi]de [yer] konumuna konursa sıra bozulmaz mı?
bool yerDogru(List<Kartim> dizi, Kartim kart, int yer) =>
    (yer == 0 || dizi[yer - 1].yil <= kart.yil) &&
    (yer == dizi.length || kart.yil <= dizi[yer].yil);

class KronolojiOyunu extends StatefulWidget {
  const KronolojiOyunu({super.key});

  @override
  State<KronolojiOyunu> createState() => _KronolojiOyunuState();
}

class _KronolojiOyunuState extends State<KronolojiOyunu> {
  late List<Kartim> deste;
  late List<Kartim> dizi;
  int can = 3, seri = 0;
  String mesaj = 'Kartın zaman çizgisindeki yerine dokun.';

  bool _kuruldu = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_kuruldu) return;
    _kuruldu = true;
    basla();
  }

  void basla() {
    deste = kronolojiDestesi(null, Kapsam.of(context).kademe);
    dizi = [deste.removeLast()];
    can = 3;
    seri = 0;
  }

  void yerlestir(int yer) {
    final d = Kapsam.of(context);
    final kart = deste.removeLast();
    final oldu = yerDogru(dizi, kart, yer);
    cevapSesi(context, oldu);
    setState(() {
      // Yanlış da olsa kart doğru yerine girer; oyuncu öğrenir.
      final i = dizi.indexWhere((x) => x.yil > kart.yil);
      dizi.insert(i < 0 ? dizi.length : i, kart);
      if (oldu) {
        seri++;
        mesaj = 'Doğru! ${yilYaz(kart.yil)}';
      } else {
        can--;
        seri = 0;
        mesaj = '${kart.ad}: ${yilYaz(kart.yil)}';
      }
    });
    if (oldu) {
      d.puanEkle(5);
      d.rekorKaydet(seri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rekor = Kapsam.of(context).rekor;
    final bitti = can == 0 || deste.isEmpty;
    return oyunSayfasi('Kronoloji Kartları', [
      OyunDurumu(
          sol: '${dizi.length} kart', can: can, sag: 'Seri $seri • Rekor $rekor'),
      Text(mesaj, textAlign: TextAlign.center),
      const SizedBox(height: 10),
      if (bitti) ...[
        Sonuc('${dizi.length} kart dizdin',
            ikon: Icons.style, basari: dizi.length >= 6),
        FilledButton(
            onPressed: () => setState(basla), child: const Text('Yeni oyun')),
        const SizedBox(height: 12),
      ] else
        SoruKarti(deste.last.ad),
      for (var i = 0; i <= dizi.length; i++) ...[
        if (!bitti)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton.icon(
              key: Key('yer$i'),
              onPressed: () => yerlestir(i),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Buraya'),
            ),
          ),
        if (i < dizi.length)
          Kart(child: Text('${yilYaz(dizi[i].yil)}  •  ${dizi[i].ad}')),
      ],
    ]);
  }
}

// ---------------- Düello ----------------

class DuelloOyunu extends StatefulWidget {
  const DuelloOyunu({super.key});

  @override
  State<DuelloOyunu> createState() => _DuelloOyunuState();
}

class _DuelloOyunuState extends State<DuelloOyunu> {
  static const hedef = 5;
  late final havuz = [
    for (final c in cagHavuzu(Kapsam.of(context).kademe)) ...c
  ]..shuffle();
  final puan = [0, 0];
  int no = 0;
  Sual? sual;
  int? kazanan; // Bu soruyu bilen oyuncu.
  final yanlis = <int>{};

  Sual hazirla() => sualCoz(
      havuz[no % havuz.length], Kapsam.of(context).kademe);

  bool get turBitti => kazanan != null || yanlis.length == 2;
  bool get oyunBitti => puan.any((p) => p >= hedef);

  void bas(int oyuncu, String y) {
    if (turBitti || yanlis.contains(oyuncu)) return;
    cevapSesi(context, y == sual!.dogru);
    setState(() {
      if (y == sual!.dogru) {
        kazanan = oyuncu;
        puan[oyuncu]++;
      } else {
        yanlis.add(oyuncu);
      }
    });
  }

  void sonraki() => setState(() {
        if (oyunBitti) puan.fillRange(0, 2, 0);
        no++;
        sual = null;
        kazanan = null;
        yanlis.clear();
      });

  Widget yari(int oyuncu, Sual s) {
    final renk = [kYesil, kBakir][oyuncu];
    final durum = oyunBitti
        ? (puan[oyuncu] >= hedef ? 'Kazandın! 🏆' : 'Bu kez rakibin kazandı.')
        : kazanan == oyuncu
            ? 'Puan senin!'
            : yanlis.contains(oyuncu)
                ? 'Yanlış, bekle.'
                : 'Oyuncu ${oyuncu + 1}';
    return Expanded(
      child: Container(
        color: renk.withValues(alpha: 0.1),
        padding: const EdgeInsets.all(10),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 360,
            child: Column(children: [
              Text('$durum  •  ${puan[oyuncu]}/$hedef',
                  style:
                      TextStyle(color: renk, fontWeight: FontWeight.w900)),
              const SizedBox(height: 6),
              Text(s.soru,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              for (final y in s.secenekler)
                Secenek(y,
                    onTap: () => bas(oyuncu, y),
                    sonuc: turBitti && y == s.dogru ? true : null),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = sual ??= hazirla();
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          // Üstteki oyuncu telefonu karşıdan tutar.
          RotatedBoxYari(child: yari(1, s)),
          Row(children: [
            IconButton(
              tooltip: 'Çık',
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
            Expanded(
              child: turBitti
                  ? FilledButton(
                      onPressed: sonraki,
                      child: Text(oyunBitti ? 'Rövanş' : 'Sıradaki soru'))
                  : const Text('İlk doğru dokunan puanı alır',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: kSoluk)),
            ),
            const SizedBox(width: 48),
          ]),
          yari(0, s),
        ]),
      ),
    );
  }
}

/// [Expanded] çocuğu 180 derece döndürür.
class RotatedBoxYari extends StatelessWidget {
  const RotatedBoxYari({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Expanded(
        child: RotatedBox(
          quarterTurns: 2,
          child: Column(children: [child]),
        ),
      );
}
