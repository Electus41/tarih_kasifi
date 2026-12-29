import 'package:flutter/material.dart';
import 'durum.dart';
import 'ortak.dart';
import 'veri.dart';

const _gunAdlari = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];

/// En az beş cevap verilen çağlar arasında başarısı en düşük olan.
int? zorlandigiCag(Profil p) {
  int? sonuc;
  for (var c = 0; c < caglar.length; c++) {
    if (p.cagToplam[c] < 5) continue;
    if (sonuc == null || _oran(p, c) < _oran(p, sonuc)) sonuc = c;
  }
  return sonuc;
}

double _oran(Profil p, int c) =>
    p.cagToplam[c] == 0 ? 0 : p.cagDogru[c] / p.cagToplam[c];

/// Ebeveyn bölümündeki çocuk raporu; yalnızca bu cihazdaki kayıtlardan.
class RaporSayfasi extends StatelessWidget {
  const RaporSayfasi({super.key, required this.profil});
  final Profil profil;

  @override
  Widget build(BuildContext context) {
    Kapsam.of(context); // Kayıt değişince sayfa yenilensin.
    final p = profil;
    final bugun = gunNo();
    final gunler = [for (var g = bugun - 6; g <= bugun; g++) g];
    final dakikalar = [for (final g in gunler) (p.gunler['$g'] ?? 0) ~/ 60];
    final enCok = dakikalar.fold(1, (a, b) => a > b ? a : b);
    final sorular = [for (final g in gunler) p.soruGunleri['$g'] ?? 0]
        .fold(0, (a, b) => a + b);
    final zor = zorlandigiCag(p);
    return Scaffold(
      appBar: AppBar(title: Text('${p.ad} • Rapor')),
      body: Govde(cocuklar: [
        const Baslik('Son 7 gün'),
        Kart(
          child: Column(children: [
            SizedBox(
              // Yazı büyütülmüşse grafik de büyür.
              height: 96 + MediaQuery.textScalerOf(context).scale(40),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('${dakikalar[i]}',
                                  style: const TextStyle(fontSize: 12)),
                              Container(
                                height: 4 + 80 * dakikalar[i] / enCok,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                decoration: BoxDecoration(
                                    color: i == 6 ? kBakir : kYesil,
                                    borderRadius: BorderRadius.circular(6)),
                              ),
                              const SizedBox(height: 4),
                              // 1 Ocak 1970 perşembedir.
                              Text(_gunAdlari[(gunler[i] + 3) % 7],
                                  style: const TextStyle(
                                      color: kSoluk, fontSize: 12)),
                            ]),
                      ),
                  ]),
            ),
            const SizedBox(height: 8),
            Text(
                '${dakikalar.fold(0, (a, b) => a + b)} dakika • '
                '$sorular soru cevapladı',
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ]),
        ),
        const Baslik('Çağlara göre başarı'),
        for (var c = 0; c < caglar.length; c++)
          Kart(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    Expanded(
                        child: Text(caglar[c],
                            style: const TextStyle(
                                fontWeight: FontWeight.w800))),
                    Text(p.cagToplam[c] == 0
                        ? 'Henüz soru yok'
                        : '%${(_oran(p, c) * 100).round()} • '
                            '${p.cagDogru[c]} / ${p.cagToplam[c]}'),
                  ]),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                      value: _oran(p, c),
                      color: _oran(p, c) >= 0.6 ? kYesil : kBakir),
                ]),
          ),
        const Baslik('Değerlendirme'),
        Kart(
          renk: kVurgu,
          child: Text(
              zor == null
                  ? 'Değerlendirme için bir çağdan en az 5 soru cevaplanmalı.'
                  : '${_oran(p, zor) < 0.6 ? 'Desteğe en çok ihtiyaç duyduğu çağ' : 'Hepsi iyi gidiyor; en düşük oran'}: ${caglar[zor]}. '
                      'Yanlışlarım defterinde ${p.yanlislar.length} soru var.',
              style: const TextStyle(height: 1.5)),
        ),
        const Aciklama('Bu rapor yalnızca bu cihazda tutulur, '
            'kimseye gönderilmez.'),
      ]),
    );
  }
}
