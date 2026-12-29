import 'package:flutter/material.dart';
import 'durum.dart';
import 'koleksiyon.dart';
import 'ortak.dart';
import 'ozel_gun.dart';
import 'haftalik.dart';
import 'karar.dart';
import 'cag_finali.dart';
import 'kissa.dart';
import 'pasaport.dart';

typedef Basarim = ({String ad, String nasil, IconData ikon, int simdi, int hedef});

/// Başarımlar kayıtlı ilerlemeden hesaplanır; ayrıca saklanmaz.
List<Basarim> basarimlar(Durum d) {
  final yildiz =
      [for (var i = 0; i < 12; i++) d.yildiz('$i')].fold(0, (a, b) => a + b);
  Basarim b(String ad, String nasil, IconData ikon, int simdi, int hedef) =>
      (
        ad: ad,
        nasil: nasil,
        ikon: ikon,
        simdi: simdi > hedef ? hedef : simdi,
        hedef: hedef
      );
  return [
    b('İlk Adım', '10 puan topla', Icons.flag, d.puan, 10),
    b('Yüzler Kulübü', '100 puan topla', Icons.military_tech, d.puan, 100),
    b('Puan Ustası', '600 puan topla', Icons.workspace_premium, d.puan, 600),
    b('Üç Gün Üst Üste', '3 günlük seri yap', Icons.local_fire_department,
        d.seri, 3),
    b('Tam Hafta', '7 günlük seri yap', Icons.calendar_month, d.seri, 7),
    b('Görev Eri', '5 günlük görev bitir', Icons.task_alt,
        d.aktif?.gorevSayisi ?? 0, 5),
    b('Zaman Yolcusu', 'Yolculukta 12 yıldız topla', Icons.rocket_launch,
        yildiz, 12),
    b('Yıldız Avcısı', 'Yolculukta 36 yıldızın hepsini topla', Icons.stars,
        yildiz, 36),
    b('Koleksiyoncu', '10 tarih kartı aç', Icons.style,
        d.kartSayisi(kartSirasi.length), 10),
    b('Kronoloji Ustası', 'Kronolojide 8 kartlık seri yap', Icons.timeline,
        d.rekor, 8),
    b('Şimşek', 'Yıldırım Turunda 15 doğru yap', Icons.bolt,
        d.yildiz('yildirim'), 15),
    b('Fil Hafızası', 'Hafıza Kartlarında 3 yıldız al', Icons.psychology,
        d.yildiz('hafiza'), 3),
    b('Sadık Kâşif', '4 haftalık görev tamamla', Icons.event_repeat,
        haftaSayisi(d), 4),
    b('Müze Gezgini', '5 ilde müze damgası bas', Icons.approval,
        damgaSayisi(d), 5),
    b('Çağların Efendisi', 'Dört çağ finalini de kazan', Icons.castle,
        finalSayisi(d), 4),
    b('Bayram Kâşifi', '3 özel günün rozetini kazan', Icons.celebration,
        ozelGunler.where((g) => d.yildiz(ozelAnahtar(g)) > 0).length, 3),
    b('Kıssa Dostu', '15 kıssanın dersini bul', Icons.menu_book,
        kissaSayisi(d), 15),
    b('Bilge Yarışmacı', 'Bilgi Yarışmasında 10 doğru yap', Icons.school,
        d.yildiz('yarisma'), 10),
    b('Karar Ustası', 'Kararı Sen Ver’de 60 yıldız topla', Icons.alt_route,
        [for (var i = 0; i < senaryolar.length; i++) d.yildiz('karar-$i')]
            .fold(0, (a, b) => a + b),
        60),
  ];
}

class BasarimSayfasi extends StatelessWidget {
  const BasarimSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final liste = basarimlar(Kapsam.of(context));
    final biten = liste.where((x) => x.simdi >= x.hedef).length;
    return Scaffold(
      appBar: AppBar(title: const Text('Başarımlar')),
      body: Govde(cocuklar: [
        Ozet('$biten / ${liste.length} başarım'),
        for (final x in liste)
          Satir(
            baslik: x.ad,
            alt: '${x.nasil} • ${x.simdi} / ${x.hedef}',
            ikon: x.ikon,
            renk: x.simdi >= x.hedef ? kAltin : kSoluk,
            son: x.simdi >= x.hedef
                ? const Icon(Icons.check_circle, color: kYesil)
                : null,
          ),
      ]),
    );
  }
}
