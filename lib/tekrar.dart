import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'kademe_veri.dart';
import 'okul.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'sayfalar.dart';
import 'veri.dart';
import 'yeni_oyunlar.dart' show Sual, sualCoz;

/// Soru metni → çağ sırası; üç kademenin havuzlarından bir kez kurulur.
final Map<String, int> _soruCaglari = {
  for (var k = 0; k < 3; k++)
    for (var c = 0; c < 4; c++)
      for (final s in cagHavuzu(k)[c]) s.split('|').first: c,
};

/// Cevabı ebeveyn raporuna ve gerekiyorsa Yanlışlarım defterine işler.
void sualKaydet(BuildContext context, Sual s, bool bildi, {int? cag}) =>
    Kapsam.of(context).cevapKaydet(
      [s.soru, s.dogru, ...s.secenekler.where((y) => y != s.dogru)].join('|'),
      bildi,
      cag: cag ?? _soruCaglari[s.soru],
    );

typedef TurSorusu = ({String satir, int? cag, String? aciklama});

/// Verilen soruları sırayla sorar. [aninda] kapalıysa sonuçlar sona kalır.
class SoruTuru extends StatefulWidget {
  const SoruTuru(
      {super.key,
      required this.baslik,
      required this.sorular,
      required this.sonuc,
      this.aninda = true,
      this.cevap,
      this.bitti,
      this.coz});
  final String baslik;
  final List<TurSorusu> sorular;

  /// Tur bitince gösterilen parçalar.
  final List<Widget> Function(BuildContext context, List<bool> cevaplar) sonuc;
  final bool aninda;

  /// Verilirse kayıt yerine çağrılır.
  final void Function(TurSorusu soru, bool bildi)? cevap;
  final void Function(List<bool> cevaplar)? bitti;
  final Sual Function(String satir)? coz;

  @override
  State<SoruTuru> createState() => _SoruTuruState();
}

class _SoruTuruState extends State<SoruTuru> {
  late final sualler = [
    for (final s in widget.sorular)
      widget.coz?.call(s.satir) ??
          sualCoz(s.satir, Kapsam.of(context).kademe),
  ];
  final cevaplar = <bool>[];
  int no = 0;
  String? secim;

  void sec(String y) {
    final bildi = y == sualler[no].dogru;
    if (widget.aninda) cevapSesi(context, bildi);
    cevaplar.add(bildi);
    if (widget.cevap != null) {
      widget.cevap!(widget.sorular[no], bildi);
    } else {
      sualKaydet(context, sualler[no], bildi, cag: widget.sorular[no].cag);
    }
    setState(() => secim = y);
    if (!widget.aninda) ilerle();
  }

  void ilerle() {
    setState(() {
      no++;
      secim = null;
    });
    if (no == sualler.length) widget.bitti?.call(cevaplar);
  }

  @override
  Widget build(BuildContext context) {
    if (no >= sualler.length) {
      return oyunSayfasi(widget.baslik, widget.sonuc(context, cevaplar));
    }
    final s = sualler[no];
    final aciklama = widget.sorular[no].aciklama;
    return oyunSayfasi(widget.baslik, [
      OyunDurumu(
          sol: 'Soru ${no + 1} / ${sualler.length}',
          sag: widget.aninda
              ? '${cevaplar.where((c) => c).length} doğru'
              : null,
          oran: no / sualler.length),
      SoruKarti(s.soru),
      for (final y in s.secenekler)
        Secenek(y,
            key: ValueKey('$no-$y'),
            sonuc: isaret(y, secim, s.dogru),
            onTap: secim == null ? () => sec(y) : null),
      if (secim != null) ...[
        if (aciklama != null) Kart(renk: kVurgu, child: Text(aciklama)),
        FilledButton(
            onPressed: ilerle,
            child: Text(
                no == sualler.length - 1 ? 'Sonucu gör' : 'Devam et')),
      ],
    ]);
  }
}

/// Okul bölümündeki ve ana sayfadaki kısa kart.
class TekrarKarti extends StatelessWidget {
  const TekrarKarti({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final bekleyen = d.tekrarZamani.length;
    return Satir(
      baslik: 'Yanlışlarım',
      alt: bekleyen > 0
          ? '$bekleyen soru seni bekliyor'
          : d.yanlisSayisi > 0
              ? 'Bugünlük tamam • ${d.yanlisSayisi} soru defterde'
              : 'Bilemediğin sorular burada birikir',
      ikon: Icons.replay_circle_filled,
      renk: kMor,
      onTap: () => git(context, const TekrarSayfasi()),
    );
  }
}

/// Bir çağda çalışılacak üniteler; ilkokulda ünite yoksa zaman tüneli.
List<Widget> calismaSatirlari(BuildContext context, int cag, int adet) {
  final uniteler = cagUniteleri(cag, Kapsam.of(context).kademe);
  final alt = '$adet yanlışın bu konudan';
  return [
    for (final u in uniteler)
      Satir(
          baslik: u.ad,
          alt: '${u.sinif}. sınıf • $alt',
          ikon: Icons.menu_book,
          renk: kYesil,
          onTap: () => git(context, UniteSayfasi(unite: u))),
    if (uniteler.isEmpty)
      Satir(
          baslik: '${caglar[cag]} olaylarını oku',
          alt: alt,
          ikon: Icons.timeline,
          renk: kYesil,
          onTap: () => git(context, ZamanTuneli(ilkCag: cag))),
  ];
}

class TekrarSayfasi extends StatelessWidget {
  const TekrarSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final bekleyen = d.tekrarZamani;
    return oyunSayfasi('Yanlışlarım', [
      Ozet('${bekleyen.length} soru hazır'),
      const Aciklama(
          'Bilemediğin soru deftere girer. Doğru bildikçe 3 ve 7 gün sonra '
          'yeniden sorulur; üçüncü doğruda defterden çıkar, +5 puan gelir.'),
      if (bekleyen.isEmpty)
        Kart(
            child: Text(
                d.yanlisSayisi == 0
                    ? 'Defterin boş. Oyun oynadıkça burası dolacak.'
                    : 'Bugün tekrar edilecek soru yok. Yarın yine bak!',
                textAlign: TextAlign.center))
      else
        FilledButton(
          onPressed: () => git(
            context,
            SoruTuru(
              baslik: 'Yanlışlarım',
              sorular: [
                for (final s in bekleyen.take(10))
                  (satir: s, cag: null, aciklama: null)
              ],
              cevap: (s, bildi) => d.tekrarSonucu(s.satir, bildi),
              sonuc: (context, c) => [
                Sonuc('${c.where((x) => x).length} / ${c.length} doğru',
                    alt: 'Yanlış yapmak öğrenmenin parçasıdır.',
                    ikon: Icons.replay_circle_filled,
                    basari: c.contains(true)),
                FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Deftere dön')),
              ],
            ),
          ),
          child: Text('Tekrara başla (${bekleyen.length.clamp(1, 10)} soru)'),
        ),
      if (d.yanlisCaglari.isNotEmpty) ...[
        const Baslik('Önce konuya çalış'),
        // En çok yanlış yapılan çağ üstte.
        for (final e in d.yanlisCaglari.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value)))
          ...calismaSatirlari(context, e.key, e.value),
      ],
    ]);
  }
}
