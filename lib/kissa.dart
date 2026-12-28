import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'ses.dart';
import 'kissa_veri.dart';

export 'kissa_veri.dart';

const _ikonlar = [
  Icons.balance,
  Icons.fitness_center,
  Icons.favorite,
  Icons.lightbulb,
  Icons.verified,
  Icons.flag,
];
const _renkler = [kMurekkep, kBakir, kBakir, kAltin, kYesil, kMor];

class KissaSatiri extends StatelessWidget {
  const KissaSatiri({super.key, required this.kissa});
  final Kissa kissa;

  @override
  Widget build(BuildContext context) => Satir(
        baslik: kissa.baslik,
        alt: '${temalar[kissa.tema]} • ${kissa.tur}',
        ikon: _ikonlar[kissa.tema],
        renk: _renkler[kissa.tema],
        onTap: () => git(context, KissaDetay(kissa: kissa)),
      );
}

class KissaSayfasi extends StatefulWidget {
  const KissaSayfasi({super.key});

  @override
  State<KissaSayfasi> createState() => _KissaSayfasiState();
}

class _KissaSayfasiState extends State<KissaSayfasi> {
  int? tema;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kıssalar')),
        body: Govde(cocuklar: [
          Wrap(spacing: 8, runSpacing: 4, children: [
            for (var i = 0; i < temalar.length; i++)
              ChoiceChip(
                label: Text(temalar[i]),
                selected: tema == i,
                onSelected: (s) => setState(() => tema = s ? i : null),
              ),
          ]),
          const SizedBox(height: 12),
          for (final k in kissalar)
            if (tema == null || k.tema == tema) KissaSatiri(kissa: k),
        ]),
      );
}

class KissaDetay extends StatelessWidget {
  const KissaDetay({super.key, required this.kissa});
  final Kissa kissa;

  @override
  Widget build(BuildContext context) {
    final sirada = kissalar[(kissalar.indexOf(kissa) + 1) % kissalar.length];
    final buyuk = Kapsam.of(context).kademe == 0;
    return Scaffold(
      appBar: AppBar(),
      body: Govde(cocuklar: [
        Icon(_ikonlar[kissa.tema], size: 72, color: _renkler[kissa.tema]),
        const SizedBox(height: 8),
        Text(kissa.tur.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: kBakir, fontSize: 12, fontWeight: FontWeight.w800)),
        Text(kissa.baslik,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: kMurekkep, fontSize: 24, fontWeight: FontWeight.w900)),
        const SizedBox(height: 14),
        Kart(
            child: Text(kissa.metin,
                style: TextStyle(fontSize: buyuk ? 19 : 17, height: 1.6))),
        SesDugmesi('${kissa.metin} ${kissa.ders}'),
        Kart(
          renk: const Color(0xFFFFF1D6),
          child: Text('Ders: ${kissa.ders}',
              style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700, color: kYesil)),
        ),
        const Baslik('Sen ne düşünüyorsun?'),
        Text(kissa.soru, style: const TextStyle(fontSize: 17, height: 1.5)),
        const SizedBox(height: 18),
        FilledButton(
          onPressed: () => Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (_) => KissaDetay(kissa: sirada))),
          child: const Text('Sıradaki kıssa'),
        ),
      ]),
    );
  }
}
