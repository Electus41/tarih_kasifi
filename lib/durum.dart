import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Rozet {
  const Rozet(this.ad, this.puan, this.ikon);
  final String ad;
  final int puan;
  final IconData ikon;
}

const rozetler = [
  Rozet('Çırak Kâşif', 0, Icons.explore),
  Rozet('Meraklı Gezgin', 50, Icons.hiking),
  Rozet('İz Sürücü', 150, Icons.travel_explore),
  Rozet('Vakanüvis', 300, Icons.history_edu),
  Rozet('Tarih Ustası', 600, Icons.workspace_premium),
];

class Durum extends ChangeNotifier {
  int puan = 0, kademe = 1, seri = 1;
  final favoriler = <String>{};
  SharedPreferences? _kayit;

  Rozet get rozet => rozetler.lastWhere((r) => puan >= r.puan);

  Rozet? get sonrakiRozet {
    for (final r in rozetler) {
      if (r.puan > puan) return r;
    }
    return null;
  }

  Future<void> yukle() async {
    final k = await SharedPreferences.getInstance();
    _kayit = k;
    puan = k.getInt('puan') ?? 0;
    kademe = k.getInt('kademe') ?? 1;
    favoriler.addAll(k.getStringList('favoriler') ?? []);

    // Arka arkaya kaç gün girildiği.
    final simdi = DateTime.now();
    final bugun =
        DateTime.utc(simdi.year, simdi.month, simdi.day).millisecondsSinceEpoch ~/
            Duration.millisecondsPerDay;
    final son = k.getInt('sonGun');
    seri = k.getInt('seri') ?? 1;
    if (son != bugun) {
      seri = son == bugun - 1 ? seri + 1 : 1;
      await k.setInt('sonGun', bugun);
      await k.setInt('seri', seri);
    }
    notifyListeners();
  }

  void puanEkle(int p) {
    puan += p;
    _kayit?.setInt('puan', puan);
    notifyListeners();
  }

  void kademeSec(int k) {
    kademe = k;
    _kayit?.setInt('kademe', k);
    notifyListeners();
  }

  void favoriDegistir(String ad) {
    if (!favoriler.remove(ad)) favoriler.add(ad);
    _kayit?.setStringList('favoriler', favoriler.toList());
    notifyListeners();
  }
}

class Kapsam extends InheritedNotifier<Durum> {
  const Kapsam({super.key, required Durum durum, required super.child})
      : super(notifier: durum);

  static Durum of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Kapsam>()!.notifier!;
}
