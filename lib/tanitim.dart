import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';

const _sayfalar = [
  (Icons.explore, 'Tarihi keşfet',
      'Olaylar, kişiler, kıssalar ve canlı hikâyeler seni bekliyor.'),
  (Icons.extension, 'Oynayarak öğren',
      'Puan topla, yıldız kazan, tarih kartlarını biriktir.'),
  (Icons.family_restroom, 'Ailen de yanında',
      'Ebeveynler süre sınırı koyabilir. Bilgilerin bu cihazda kalır.'),
];

/// İlk açılışta bir kez gösterilen tanıtım.
class Tanitim extends StatefulWidget {
  const Tanitim({super.key});

  @override
  State<Tanitim> createState() => _TanitimState();
}

class _TanitimState extends State<Tanitim> {
  int no = 0;

  @override
  Widget build(BuildContext context) {
    final (ikon, baslik, metin) = _sayfalar[no];
    final d = Kapsam.of(context);
    return Scaffold(
      backgroundColor: kMurekkep,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                      onPressed: d.tanitimBitti,
                      child: const Text('Geç',
                          style: TextStyle(color: Colors.white70))),
                ),
                const Spacer(),
                Icon(ikon, size: 120, color: kAltin),
                const SizedBox(height: 28),
                Text(baslik,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                Text(metin,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 17, height: 1.5)),
                const Spacer(),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (var i = 0; i < _sayfalar.length; i++)
                    Container(
                      width: i == no ? 22 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                          color: i == no ? kAltin : Colors.white24,
                          borderRadius: BorderRadius.circular(4)),
                    ),
                ]),
                const SizedBox(height: 18),
                FilledButton(
                  style: FilledButton.styleFrom(
                      backgroundColor: kAltin,
                      foregroundColor: kMurekkep,
                      minimumSize: const Size.fromHeight(52)),
                  onPressed: no < _sayfalar.length - 1
                      ? () => setState(() => no++)
                      : d.tanitimBitti,
                  child: Text(
                      no < _sayfalar.length - 1 ? 'İleri' : 'Hadi başlayalım'),
                ),
                const SizedBox(height: 14),
                const Text(kImza,
                    style: TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                        letterSpacing: 1)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
