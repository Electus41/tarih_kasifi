import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'kasif.dart';

/// Aynı cihazdaki profillerin puan sıralaması.
class AileSayfasi extends StatelessWidget {
  const AileSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final sirali = [...Kapsam.of(context).profiller]
      ..sort((a, b) => b.puan.compareTo(a.puan));
    return Scaffold(
      appBar: AppBar(title: const Text('Aile Tablosu')),
      body: Govde(cocuklar: [
        for (var i = 0; i < sirali.length; i++)
          Kart(
            renk: i == 0 ? kVurgu : Colors.white,
            child: Row(children: [
              CircleAvatar(
                  backgroundColor: i == 0 ? kAltin : kSoluk,
                  foregroundColor: Colors.white,
                  child: Text('${i + 1}')),
              const SizedBox(width: 10),
              KasifResmi(sirali[i].kasif, kiz: sirali[i].kiz ?? false),
              const SizedBox(width: 12),
              Expanded(
                  child: Text(sirali[i].ad,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w800))),
              Text('${sirali[i].puan} puan'),
            ]),
          ),
        if (sirali.length < 2)
          const Text(
              'Yarışmak için ebeveyn bölümünden bir profil daha ekleyin.',
              textAlign: TextAlign.center,
              style: TextStyle(color: kSoluk)),
      ]),
    );
  }
}
