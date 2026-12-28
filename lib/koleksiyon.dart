import 'dart:math';
import 'package:flutter/material.dart';
import 'durum.dart';
import 'kisiler.dart';
import 'ortak.dart';
import 'veri.dart';

/// Kartların açılış sırası; herkes için aynıdır.
final List<Kisi> kartSirasi = [...kisiler]..shuffle(Random(1453));

const _renkler = [kBakir, kYesil, kMor, kMurekkep, Color(0xFF9A6A12), kYesil];

class KoleksiyonSayfasi extends StatelessWidget {
  const KoleksiyonSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final acik = Kapsam.of(context).kartSayisi(kartSirasi.length);
    return Scaffold(
      appBar: AppBar(title: const Text('Kartlarım')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                    '$acik / ${kartSirasi.length} kart\n'
                    'Her 40 puanda ve her günlük görevde yeni kart açılır.',
                    textAlign: TextAlign.center),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 140,
                          childAspectRatio: .75,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10),
                  itemCount: kartSirasi.length,
                  itemBuilder: (context, i) {
                    final k = kartSirasi[i];
                    final acikMi = i < acik;
                    return Material(
                      color: acikMi ? _renkler[k.kategori] : Colors.black12,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: acikMi
                            ? () => git(context, KisiSayfasi(kisi: k))
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(acikMi ? Icons.person : Icons.lock,
                                    size: 40,
                                    color: acikMi ? Colors.white : kSoluk),
                                const SizedBox(height: 8),
                                Text(acikMi ? k.ad : '?',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: acikMi ? Colors.white : kSoluk,
                                        fontWeight: FontWeight.w800)),
                                if (acikMi)
                                  Text(kategoriler[k.kategori],
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10)),
                              ]),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
