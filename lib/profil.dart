import 'package:flutter/material.dart';
import 'basarimlar.dart';
import 'aile.dart';
import 'durum.dart';
import 'ebeveyn.dart';
import 'gizlilik.dart';
import 'koleksiyon.dart';
import 'kisiler.dart';
import 'ortak.dart';
import 'kasif.dart';
import 'kasif_sekil.dart';
import 'veri.dart';
import 'sayfalar.dart';

class ProfilEkrani extends StatelessWidget {
  const ProfilEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    final sonraki = d.sonrakiRozet;
    return Govde(cocuklar: [
      Baslik(d.aktif?.ad ?? 'Profilim'),
      // Süre sınırı varken profil değiştirmek ebeveyn bölümünden yapılır.
      if (d.profiller.length > 1 && !(d.kilitli && d.sinir > 0))
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Wrap(spacing: 8, children: [
            for (var i = 0; i < d.profiller.length; i++)
              ChoiceChip(
                label: Text(d.profiller[i].ad),
                selected: d.sira == i,
                onSelected: (_) => d.profilSec(i),
              ),
          ]),
        ),
      Kart(
        child: Column(children: [
          SizedBox(
              width: 132,
              child: KasifSahnesi(d.kasif,
                  kes: KasifCizer.bas, kose: 32, kiz: d.kiz)),
          const SizedBox(height: 8),
          Text(d.rozet.ad,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('${d.puan} puan • ${d.seri} günlük seri'),
          if (sonraki != null) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(value: d.puan / sonraki.puan),
            const SizedBox(height: 6),
            Text('Sıradaki rozet: ${sonraki.ad} (${sonraki.puan} puan)',
                style: const TextStyle(color: kSoluk, fontSize: 12)),
          ],
        ]),
      ),
      Satir(
        baslik: 'Kâşifim',
        alt: 'Puanınla şapka, kıyafet ve eşya aç',
        ikon: Icons.face,
        onTap: () => git(context, const KasifSayfasi()),
      ),
      Satir(
        baslik: 'Başarımlar',
        alt:
            '${basarimlar(d).where((x) => x.simdi >= x.hedef).length} / ${basarimlar(d).length} tamamlandı',
        ikon: Icons.emoji_events,
        renk: kBakir,
        onTap: () => git(context, const BasarimSayfasi()),
      ),
      Satir(
        baslik: 'Kartlarım',
        alt: '${d.kartSayisi(kartSirasi.length)} / ${kartSirasi.length} tarih kartı',
        ikon: Icons.style,
        renk: kAltin,
        onTap: () => git(context, const KoleksiyonSayfasi()),
      ),
      const Baslik('Okul kademem'),
      if (d.kilitli)
        Text('${kademeler[d.kademe]} • ebeveyn bölümünden değiştirilir',
            style: const TextStyle(color: kSoluk))
      else
        SegmentedButton<int>(
          segments: [
            for (var i = 0; i < kademeler.length; i++)
              ButtonSegment(value: i, label: Text(kademeler[i])),
          ],
          selected: {d.kademe},
          onSelectionChanged: (s) => d.kademeSec(s.first),
        ),
      const Baslik('Aile'),
      Satir(
        baslik: 'Aile Tablosu',
        alt: 'Bu cihazdaki profillerin puan yarışı',
        ikon: Icons.leaderboard,
        renk: kAltin,
        onTap: () => git(context, const AileSayfasi()),
      ),
      Satir(
        baslik: 'Ebeveyn bölümü',
        alt: 'Süre sınırı, profiller, ilerleme',
        ikon: Icons.family_restroom,
        renk: kMor,
        onTap: () => git(context, const EbeveynSayfasi()),
      ),
      const Baslik('Kaydettiklerim'),
      // ':' içeren kayıtlar damga ve haftalık rozettir.
      if (d.favoriler.every((f) => f.contains(':')))
        const Text('Olay ve kişilerdeki yer imi simgesine dokunarak kaydet.',
            style: TextStyle(color: kSoluk)),
      for (final o in olaylar.where((o) => d.favoriler.contains(o.baslik)))
        OlayKarti(olay: o),
      for (final k in kisiler.where((k) => d.favoriler.contains(k.ad)))
        KisiSatiri(kisi: k),
      const Baslik('Uygulama'),
      Kart(
        child: Row(children: [
          const Icon(Icons.volume_up, color: kYesil),
          const SizedBox(width: 14),
          const Expanded(child: Text('Ses efektleri')),
          Switch(value: d.sesli, onChanged: d.sesSec),
        ]),
      ),
      Satir(
        baslik: 'Gizlilik',
        alt: 'Bilgilerin nerede saklandığı ve yasal bilgiler',
        ikon: Icons.lock_outline,
        onTap: () => git(context, const GizlilikSayfasi()),
      ),
      Satir(
        baslik: 'Hakkında',
        alt: 'Tarih Kâşifi 0.4',
        ikon: Icons.info_outline,
        onTap: () => showDialog<void>(
          context: context,
          builder: (c) => AlertDialog(
            content: const Column(mainAxisSize: MainAxisSize.min, children: [
              Logo(boyut: 72),
              SizedBox(height: 14),
              Ozet('Tarih Kâşifi'),
              Text('Sürüm 0.4', style: TextStyle(color: kSoluk)),
              SizedBox(height: 14),
              Text(
                  'İlkokul, ortaokul ve lise öğrencileri için tarih uygulaması.',
                  textAlign: TextAlign.center),
              SizedBox(height: 14),
              Text('© 2026 $kImza', style: TextStyle(color: kSoluk)),
            ]),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(c),
                  child: const Text('Kapat')),
            ],
          ),
        ),
      ),
      const Padding(
        padding: EdgeInsets.only(top: 20, bottom: 4),
        child: Text(kImza,
            textAlign: TextAlign.center,
            style: TextStyle(color: kSoluk, fontSize: 12, letterSpacing: 1)),
      ),
    ]);
  }
}
