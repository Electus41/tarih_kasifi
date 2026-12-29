import 'package:flutter/material.dart';
import 'durum.dart';
import 'efekt.dart';
import 'ortak.dart';
import 'oyun_ortak.dart';
import 'veri.dart';
import 'zaman_makinesi.dart';

/// [cag] çağından, yılları farklı olaylar: ilkokulda 3, sonra 4 ve 5.
List<Olay> cagOlaylari(int cag, [int kademe = 1]) {
  final sonuc = <Olay>[];
  for (final o in olaylar.where((o) => o.cag == cag).toList()..shuffle()) {
    if (sonuc.length < 3 + kademe && sonuc.every((x) => x.yil != o.yil)) sonuc.add(o);
  }
  return sonuc;
}

/// Dört olayı eskiden yeniye dizme görevi.
class SiralaGorevi extends StatefulWidget {
  const SiralaGorevi({super.key, required this.cag, required this.bitti});
  final int cag;
  final VoidCallback bitti;

  @override
  State<SiralaGorevi> createState() => _SiralaGoreviState();
}

class _SiralaGoreviState extends State<SiralaGorevi> {
  late final karisik =
      cagOlaylari(widget.cag, Kapsam.of(context).kademe);
  late final dogru = [...karisik]..sort((a, b) => a.yil.compareTo(b.yil));
  int sira = 0;
  String mesaj = 'En eski olaydan başlayarak dokun.';

  void dokun(Olay o) {
    final bildi = dogru[sira] == o;
    cevapSesi(context, bildi);
    setState(() {
      if (bildi) sira++;
      mesaj = !bildi
          ? 'Daha eski bir olay var.'
          : sira == dogru.length
              ? 'Zaman çizgisi tamam!'
              : 'Doğru, sıradaki?';
    });
  }

  @override
  Widget build(BuildContext context) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SoruKarti('Olayları eskiden yeniye diz'),
            Aciklama(mesaj),
            for (final o in karisik)
              Secenek(
                dogru.indexOf(o) < sira
                    ? '${o.baslik} (${yilYaz(o.yil)})'
                    : o.baslik,
                sonuc: dogru.indexOf(o) < sira ? true : null,
                onTap: dogru.indexOf(o) < sira ? null : () => dokun(o),
              ),
            if (sira == dogru.length)
              FilledButton(
                  onPressed: widget.bitti, child: const Text('Devam et')),
          ]);
}

/// Sekiz eşya arasından çağa ait dördünü bulma görevi.
class EsyaAvi extends StatefulWidget {
  const EsyaAvi({super.key, required this.cag, required this.bitti});
  final int cag;
  final VoidCallback bitti;

  @override
  State<EsyaAvi> createState() => _EsyaAviState();
}

class _EsyaAviState extends State<EsyaAvi> {
  late final esyalar = esyaHavuzu(Kapsam.of(context).kademe);
  late final aranan =
      (List.of(esyalar[widget.cag])..shuffle()).take(4).toSet();
  late final hepsi = [
    ...aranan,
    ...([
      for (var c = 0; c < esyalar.length; c++)
        if (c != widget.cag) ...esyalar[c]
    ]..shuffle())
        .take(4),
  ]..shuffle();
  final bulunan = <String>{}, yanlis = <String>{};

  void dokun(String e) {
    final bildi = aranan.contains(e);
    cevapSesi(context, bildi);
    setState(() => (bildi ? bulunan : yanlis).add(e));
  }

  @override
  Widget build(BuildContext context) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SoruKarti('${caglar[widget.cag]} eşyalarını bul'),
            Aciklama('${bulunan.length} / ${aranan.length} eşya bulundu'),
            for (final e in hepsi)
              Secenek(
                e,
                sonuc: bulunan.contains(e)
                    ? true
                    : yanlis.contains(e)
                        ? false
                        : null,
                onTap: bulunan.contains(e) ||
                        yanlis.contains(e) ||
                        bulunan.length == aranan.length
                    ? null
                    : () => dokun(e),
              ),
            if (bulunan.length == aranan.length)
              FilledButton(
                  onPressed: widget.bitti, child: const Text('Devam et')),
          ]);
}
