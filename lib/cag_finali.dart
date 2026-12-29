import 'package:flutter/material.dart';
import 'durum.dart';
import 'gorev_parcalari.dart';
import 'kademe_veri.dart';
import 'ortak.dart';
import 'sertifika.dart';
import 'oyun_ortak.dart';
import 'tekrar.dart';
import 'veri.dart';

const _soru = 8, _gecme = 6;

bool finalAcik(Durum d, int cag) =>
    [for (var b = 0; b < 3; b++) d.yildiz('${cag * 3 + b}')].every((y) => y > 0);

int finalSayisi(Durum d) =>
    [for (var c = 0; c < caglar.length; c++) d.yildiz('final-$c')]
        .fold(0, (a, b) => a + b);

class FinalKarti extends StatelessWidget {
  const FinalKarti({super.key, required this.cag});
  final int cag;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final acik = finalAcik(d, cag);
    final tamam = d.yildiz('final-$cag') > 0;
    return Satir(
      baslik: '${caglar[cag]} Finali',
      alt: tamam
          ? 'Taç senin! Yeniden oynayabilirsin.'
          : acik
              ? '3 aşama • +40 puan ve taç'
              : 'Üç bölümü de geçince açılır',
      ikon: tamam
          ? Icons.workspace_premium
          : acik
              ? Icons.castle
              : Icons.lock,
      renk: acik ? kAltin : kSoluk,
      onTap: acik ? () => git(context, FinalSayfasi(cag: cag)) : null,
    );
  }
}

/// Çağın bütün becerilerini birleştiren final: çizgi, eşya avı, sorular.
class FinalSayfasi extends StatefulWidget {
  const FinalSayfasi({super.key, required this.cag});
  final int cag;

  @override
  State<FinalSayfasi> createState() => _FinalSayfasiState();
}

class _FinalSayfasiState extends State<FinalSayfasi> {
  int asama = 0;
  late final sorular = <TurSorusu>[
    for (final s in ([...cagHavuzu(Kapsam.of(context).kademe)[widget.cag]]
          ..shuffle())
        .take(_soru))
      (satir: s, cag: widget.cag, aciklama: null)
  ];

  void bitti(List<bool> cevaplar) {
    if (cevaplar.where((c) => c).length < _gecme) return;
    final d = Kapsam.of(context);
    if (d.yildiz('final-${widget.cag}') == 0) d.puanEkle(40);
    d.yildizKaydet('final-${widget.cag}', 1);
  }

  @override
  Widget build(BuildContext context) {
    final baslik = '${caglar[widget.cag]} Finali';
    if (asama == 3) {
      return SoruTuru(
        baslik: baslik,
        sorular: sorular,
        bitti: bitti,
        sonuc: (context, c) {
          final n = c.where((x) => x).length;
          return [
            Sonuc('$n / ${c.length} doğru',
                alt: n >= _gecme
                    ? '${caglar[widget.cag]} tacını kazandın!'
                    : 'Taç için $_gecme doğru gerekiyor. Yeniden dene!',
                ikon: Icons.workspace_premium,
                basari: n >= _gecme),
            if (n >= _gecme) ...[
              OutlinedButton.icon(
                  onPressed: () =>
                      git(context, SertifikaSayfasi(cag: widget.cag)),
                  icon: const Icon(Icons.workspace_premium),
                  label: const Text('Sertifikamı gör')),
              const SizedBox(height: 10),
            ],
            FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Haritaya dön')),
          ];
        },
      );
    }
    return oyunSayfasi(baslik, [
      if (asama == 0) ...[
        DetayBasligi(
            ikon: Icons.castle,
            renk: kMurekkep,
            baslik: baslik,
            alt: 'Üç aşama, tek taç'),
        if (Kapsam.of(context).yildiz('final-${widget.cag}') > 0) ...[
          OutlinedButton.icon(
              onPressed: () =>
                  git(context, SertifikaSayfasi(cag: widget.cag)),
              icon: const Icon(Icons.workspace_premium),
              label: const Text('Sertifikamı gör')),
          const SizedBox(height: 12),
        ],
        const Kart(
            child: Text('1. Olayları zaman çizgisine diz.\n'
                '2. Çağın eşyalarını bul.\n'
                '3. 8 sorudan en az 6’sını bil.',
                style: TextStyle(fontSize: 17, height: 1.6))),
        FilledButton(
            onPressed: () => setState(() => asama = 1),
            child: const Text('Finale başla')),
      ] else if (asama == 1) ...[
        const OyunDurumu(sol: 'Aşama 1 / 3', oran: 0),
        SiralaGorevi(
            cag: widget.cag, bitti: () => setState(() => asama = 2)),
      ] else ...[
        const OyunDurumu(sol: 'Aşama 2 / 3', oran: 1 / 3),
        EsyaAvi(cag: widget.cag, bitti: () => setState(() => asama = 3)),
      ],
    ]);
  }
}
