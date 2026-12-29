import 'package:flutter/material.dart';
import 'durum.dart';
import 'muze_servisi.dart';
import 'muzeler.dart';
import 'ortak.dart';

const _on = 'damga:';

/// Damgalar favorilerle birlikte, yalnızca bu cihazda saklanır.
int damgaSayisi(Durum d) =>
    d.favoriler.where((f) => f.startsWith(_on)).length;

class PasaportSayfasi extends StatelessWidget {
  const PasaportSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final n = damgaSayisi(d);
    return Scaffold(
      appBar: AppBar(title: const Text('Müze Pasaportu')),
      body: Govde(cocuklar: [
        Text('$n / ${iller.length} ilde damga',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        LinearProgressIndicator(
            value: n / iller.length, minHeight: 10, color: kBakir),
        const SizedBox(height: 8),
        const Text('Bir ilde müze gezdiğinde ile dokun ve damganı bas.',
            textAlign: TextAlign.center, style: TextStyle(color: kSoluk)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 6, alignment: WrapAlignment.center, children: [
          for (final il in iller)
            FilterChip(
              label: Text(il),
              selected: d.favoriler.contains('$_on$il'),
              selectedColor: kAltin.withValues(alpha: 0.5),
              onSelected: (_) => dokun(context, d, il),
            ),
        ]),
      ]),
    );
  }

  Future<void> dokun(BuildContext context, Durum d, String il) async {
    if (d.favoriler.contains('$_on$il')) {
      d.favoriDegistir('$_on$il');
      return;
    }
    final cevap = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(il),
        content: const Text('Bu ilde bir müze gezdin mi?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, 'gor'),
              child: const Text('Müzeleri gör')),
          FilledButton(
              onPressed: () => Navigator.pop(c, 'bas'),
              child: const Text('Damga bas')),
        ],
      ),
    );
    if (cevap == 'bas') d.favoriDegistir('$_on$il');
    if (cevap == 'gor' && context.mounted) git(context, IlSayfasi(il: il));
  }
}
