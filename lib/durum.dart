import 'dart:convert';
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

/// Takvim gününün sıra numarası.
int gunNo([DateTime? t]) {
  final s = t ?? DateTime.now();
  return DateTime.utc(s.year, s.month, s.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}

/// Cihazda tutulan çocuk profili. Ad yerine takma ad yeterlidir.
class Profil {
  Profil({required this.ad, required this.kademe, this.kiz});

  Profil.coz(Map<String, dynamic> m)
      : ad = m['ad'] as String,
        kademe = m['kademe'] as int? ?? 1,
        kiz = m['kiz'] as bool?,
        puan = m['puan'] as int? ?? 0,
        seri = m['seri'] as int? ?? 1,
        sonGun = m['sonGun'] as int? ?? 0,
        sureGunu = m['sureGunu'] as int? ?? 0,
        saniye = m['saniye'] as int? ?? 0,
        ekSaniye = m['ekSaniye'] as int? ?? 0,
        rekor = m['rekor'] as int? ?? 0,
        puanGunu = m['puanGunu'] as int? ?? 0,
        gunPuani = m['gunPuani'] as int? ?? 0,
        soruGunu = m['soruGunu'] as int? ?? 0,
        hikayeGunu = m['hikayeGunu'] as int? ?? 0,
        odulGunu = m['odulGunu'] as int? ?? 0,
        gorevSayisi = m['gorevSayisi'] as int? ?? 0,
        yildizlar = Map<String, int>.from(m['yildizlar'] as Map? ?? {}),
        yanlislar = {
          for (final e in (m['yanlislar'] as Map? ?? {}).entries)
            e.key as String: List<int>.from(e.value as List)
        },
        cagDogru = List<int>.from(m['cagDogru'] as List? ?? [0, 0, 0, 0]),
        cagToplam = List<int>.from(m['cagToplam'] as List? ?? [0, 0, 0, 0]),
        gunler = Map<String, int>.from(m['gunler'] as Map? ?? {}),
        soruGunleri = Map<String, int>.from(m['soruGunleri'] as Map? ?? {}),
        kasif = List<int>.from(m['kasif'] as List? ?? [1, 0, 0, 0]),
        favoriler = {...(m['favoriler'] as List? ?? []).cast<String>()};

  String ad;

  /// Kâşif'in görünüşü; eski profillerde seçilmemiş (null) olabilir.
  bool? kiz;
  int kademe, puan = 0, seri = 1, sonGun = 0;
  int sureGunu = 0, saniye = 0, ekSaniye = 0;
  Set<String> favoriler = {};

  /// Zaman Yolculuğu bölüm yıldızları ve Kronoloji seri rekoru.
  Map<String, int> yildizlar = {};
  int rekor = 0;

  /// Yanlışlarım defteri: soru satırı → [doğru sayısı,
  /// sorulacağı gün, çağ (-1 bilinmiyor)].
  Map<String, List<int>> yanlislar = {};

  /// Ebeveyn raporu: çağlara göre cevaplar, günlere göre süre ve soru.
  List<int> cagDogru = [0, 0, 0, 0], cagToplam = [0, 0, 0, 0];
  Map<String, int> gunler = {}, soruGunleri = {};

  /// Karakterin şapka, kıyafet, eşya ve arka plan seçimleri.
  List<int> kasif = [1, 0, 0, 0];

  /// Günlük görev kayıtları (gün sıra numaraları).
  int puanGunu = 0, gunPuani = 0, soruGunu = 0, hikayeGunu = 0;
  int odulGunu = 0, gorevSayisi = 0;

  Map<String, dynamic> yaz() => {
        'ad': ad,
        'kademe': kademe,
        'kiz': kiz,
        'puan': puan,
        'seri': seri,
        'sonGun': sonGun,
        'sureGunu': sureGunu,
        'saniye': saniye,
        'ekSaniye': ekSaniye,
        'favoriler': favoriler.toList(),
        'yildizlar': yildizlar,
        'rekor': rekor,
        'yanlislar': yanlislar,
        'cagDogru': cagDogru,
        'cagToplam': cagToplam,
        'gunler': gunler,
        'soruGunleri': soruGunleri,
        'kasif': kasif,
        'puanGunu': puanGunu,
        'gunPuani': gunPuani,
        'soruGunu': soruGunu,
        'hikayeGunu': hikayeGunu,
        'odulGunu': odulGunu,
        'gorevSayisi': gorevSayisi,
      };
}

/// Güne ekler ve yalnızca son iki haftayı tutar.
void _guneEkle(Map<String, int> m, int n) {
  m.update('${gunNo()}', (v) => v + n, ifAbsent: () => n);
  m.removeWhere((g, _) => int.parse(g) < gunNo() - 13);
}

const _yedekBasi = 'TK1:';

List<Profil>? _yedekCoz(String kod) {
  try {
    final k = kod.replaceAll(RegExp(r'\s'), '');
    if (!k.startsWith(_yedekBasi)) return null;
    final m = jsonDecode(
        utf8.decode(base64Decode(k.substring(_yedekBasi.length)))) as Map;
    final liste = [
      for (final p in m['profiller'] as List)
        Profil.coz(p as Map<String, dynamic>)
    ];
    final gecerli = liste.isNotEmpty &&
        liste.every((p) =>
            p.kademe >= 0 &&
            p.kademe <= 2 &&
            p.cagDogru.length == 4 &&
            p.cagToplam.length == 4 &&
            p.kasif.length == 4);
    return gecerli ? liste : null;
  } catch (_) {
    return null;
  }
}

/// Yedekteki takma adlar; yedek geçersizse null.
List<String>? yedekAdlari(String kod) =>
    _yedekCoz(kod)?.map((p) => p.ad).toList();

class Durum extends ChangeNotifier {
  bool hazir = false, tanitildi = false, sesli = true;
  final profiller = <Profil>[];
  int sira = 0;

  /// Ebeveyn PIN'i; boşsa henüz belirlenmemiştir.
  String pin = '';

  /// Günlük süre sınırı (dakika); 0 sınırsız.
  int sinir = 0;
  SharedPreferences? _kayit;

  Profil? get aktif => profiller.isEmpty ? null : profiller[sira];
  int get puan => aktif?.puan ?? 0;
  int get kademe => aktif?.kademe ?? 1;
  int get seri => aktif?.seri ?? 1;
  Set<String> get favoriler => aktif?.favoriler ?? {};

  /// Ayar değiştirmek için PIN istenmeli mi?
  bool get kilitli => pin.isNotEmpty;

  Rozet get rozet => rozetler.lastWhere((r) => puan >= r.puan);

  Rozet? get sonrakiRozet {
    for (final r in rozetler) {
      if (r.puan > puan) return r;
    }
    return null;
  }

  bool get sureDoldu {
    final p = aktif;
    if (p == null || sinir == 0 || p.sureGunu != gunNo()) return false;
    return p.saniye >= sinir * 60 + p.ekSaniye;
  }

  /// Ebeveyn, Okul bölümünü alt menüden kaldırabilir.
  bool okulGizli = false;

  void okulSec(bool goster) {
    okulGizli = !goster;
    _kayit?.setBool('okulGizli', okulGizli);
    notifyListeners();
  }

  List<int> get kasif => aktif?.kasif ?? const [1, 0, 0, 0];

  bool get kiz => aktif?.kiz ?? false;

  void kizSec(bool v) {
    aktif?.kiz = v;
    _degisti();
  }

  void kasifSec(int bolum, int parca) {
    aktif?.kasif[bolum] = parca;
    _degisti();
  }

  int get yanlisSayisi => aktif?.yanlislar.length ?? 0;

  /// Defterdeki yanlışların çağlara göre sayısı.
  Map<int, int> get yanlisCaglari {
    final m = <int, int>{};
    for (final v in (aktif?.yanlislar ?? const <String, List<int>>{}).values) {
      if (v.length > 2 && v[2] >= 0) m[v[2]] = (m[v[2]] ?? 0) + 1;
    }
    return m;
  }

  /// Bugün tekrar edilecek sorular.
  List<String> get tekrarZamani => [
        for (final e in (aktif?.yanlislar ?? const <String, List<int>>{}).entries)
          if (e.value[1] <= gunNo()) e.key
      ];

  void cevapKaydet(String satir, bool bildi, {int? cag}) {
    final p = aktif;
    if (p == null) return;
    _guneEkle(p.soruGunleri, 1);
    if (cag != null) {
      p.cagToplam[cag]++;
      if (bildi) p.cagDogru[cag]++;
    }
    if (!bildi) {
      // Aynı soru şıkları farklı sırayla gelse de bir kez yazılır.
      final soru = '${satir.split('|').first}|';
      p.yanlislar
        ..removeWhere((s, _) => s.startsWith(soru))
        ..[satir] = [0, gunNo(), cag ?? -1];
      if (p.yanlislar.length > 60) {
        p.yanlislar.remove(p.yanlislar.keys.first);
      }
    }
    _degisti();
  }

  /// Doğru bildikçe soru 3 ve 7 gün sonraya kalır, üçüncüde silinir.
  void tekrarSonucu(String satir, bool bildi) {
    final p = aktif;
    if (p == null || !p.yanlislar.containsKey(satir)) return;
    _guneEkle(p.soruGunleri, 1);
    final n = bildi ? p.yanlislar[satir]![0] + 1 : 0;
    if (n >= 3) {
      p.yanlislar.remove(satir);
      _puanYaz(5);
      _gorevDenetle();
    } else {
      final eski = p.yanlislar[satir]!;
      p.yanlislar[satir] = [
        n,
        gunNo() + (bildi ? const [0, 3, 7][n] : 1),
        ...eski.skip(2),
      ];
    }
    _degisti();
  }

  /// Bugün kalan süre (saniye); sınır yoksa null. Saniyede bir değişir.
  final kalan = ValueNotifier<int?>(null);

  /// Henüz profile yazılmamış saniyeler; on beşte bir kaydedilir.
  int _bekleyen = 0;

  void _kalanYaz() {
    final p = aktif;
    if (p == null || sinir == 0) {
      kalan.value = null;
      return;
    }
    final bugun = p.sureGunu == gunNo();
    final n = sinir * 60 +
        (bugun ? p.ekSaniye - p.saniye : 0) -
        _bekleyen;
    kalan.value = n < 0 ? 0 : n;
  }

  /// Uygulama açıkken her saniye çağrılır.
  void tik() {
    if (aktif == null || sureDoldu) return;
    _bekleyen++;
    _kalanYaz();
    if (_bekleyen >= 15 || kalan.value == 0) _sureyiAktar();
  }

  void _sureyiAktar() {
    final n = _bekleyen;
    _bekleyen = 0;
    if (n > 0) sureEkle(n);
  }

  @override
  void dispose() {
    kalan.dispose();
    super.dispose();
  }

  Future<void> yukle() async {
    final k = await SharedPreferences.getInstance();
    _kayit = k;
    pin = k.getString('pin') ?? '';
    tanitildi = k.getBool('tanitildi') ?? false;
    sinir = k.getInt('sinir') ?? 0;
    sesli = k.getBool('ses') ?? true;
    okulGizli = k.getBool('okulGizli') ?? false;
    final metin = k.getString('profiller');
    if (metin != null) {
      profiller.addAll([
        for (final m in jsonDecode(metin) as List)
          Profil.coz(m as Map<String, dynamic>)
      ]);
    } else if (k.containsKey('puan') || k.containsKey('favoriler')) {
      // Profil öncesi sürümden kalan ilerleme korunur.
      profiller.add(Profil(ad: 'Kâşif', kademe: k.getInt('kademe') ?? 1)
        ..puan = k.getInt('puan') ?? 0
        ..seri = k.getInt('seri') ?? 1
        ..sonGun = k.getInt('sonGun') ?? 0
        ..favoriler = {...k.getStringList('favoriler') ?? []});
    }
    final secili = k.getInt('sira') ?? 0;
    sira = secili < profiller.length ? secili : 0;
    hazir = true;
    _girisSay();
    _degisti();
  }

  /// Arka arkaya kaç gün girildiği.
  void _girisSay() {
    final p = aktif;
    final bugun = gunNo();
    if (p == null || p.sonGun == bugun) return;
    p.seri = p.sonGun == bugun - 1 ? p.seri + 1 : 1;
    p.sonGun = bugun;
  }

  void _degisti() {
    _kayit?.setString(
        'profiller', jsonEncode([for (final p in profiller) p.yaz()]));
    _kayit?.setInt('sira', sira);
    _kayit?.setString('pin', pin);
    _kayit?.setInt('sinir', sinir);
    _kalanYaz();
    notifyListeners();
  }

  void profilEkle(String ad, int kademe, [bool? kiz]) {
    _sureyiAktar();
    final p = Profil(ad: ad, kademe: kademe, kiz: kiz);
    if (kiz ?? false) p.kasif = [0, 0, 0, 0];
    profiller.add(p);
    sira = profiller.length - 1;
    _girisSay();
    _degisti();
  }

  void profilSec(int i) {
    _sureyiAktar();
    sira = i;
    _girisSay();
    _degisti();
  }

  /// Profilleri taşıyan metin; PIN ve ayarlar içinde yoktur.
  String yedekKodu() {
    _sureyiAktar();
    return _yedekBasi +
        base64Encode(utf8.encode(jsonEncode({
          'profiller': [for (final p in profiller) p.yaz()]
        })));
  }

  bool yedekYukle(String kod) {
    final gelen = _yedekCoz(kod);
    if (gelen == null) return false;
    _bekleyen = 0;
    profiller
      ..clear()
      ..addAll(gelen);
    sira = 0;
    _girisSay();
    _degisti();
    return true;
  }

  /// Cihazdaki bütün kayıtları siler; uygulama ilk açılıştaki haline döner.
  Future<void> herSeyiSil() async {
    await _kayit?.clear();
    profiller.clear();
    sira = 0;
    pin = '';
    sinir = 0;
    tanitildi = false;
    sesli = true;
    okulGizli = false;
    _bekleyen = 0;
    _kalanYaz();
    notifyListeners();
  }

  void profilSil(int i) {
    if (profiller.length < 2) return;
    _sureyiAktar();
    profiller.removeAt(i);
    if (sira >= i && sira > 0) sira--;
    _degisti();
  }

  void sureEkle(int saniye) {
    final p = aktif;
    if (p == null || sureDoldu) return;
    if (p.sureGunu != gunNo()) {
      p
        ..sureGunu = gunNo()
        ..saniye = 0
        ..ekSaniye = 0;
    }
    p.saniye += saniye;
    _guneEkle(p.gunler, saniye);
    _degisti();
  }

  /// Ebeveyn onayıyla bugüne ek süre verir.
  void ekSureVer(int dakika) {
    final p = aktif!;
    p.ekSaniye = p.saniye - sinir * 60 + dakika * 60;
    _degisti();
  }

  void sesSec(bool acik) {
    sesli = acik;
    _kayit?.setBool('ses', acik);
    notifyListeners();
  }

  void sinirSec(int dakika) {
    sinir = dakika;
    _degisti();
  }

  void pinSec(String yeni) {
    pin = yeni;
    _degisti();
  }

  int yildiz(String bolum) => aktif?.yildizlar[bolum] ?? 0;
  int get rekor => aktif?.rekor ?? 0;

  /// En iyi sonuç saklanır.
  void yildizKaydet(String bolum, int n) {
    if (n <= yildiz(bolum)) return;
    aktif?.yildizlar[bolum] = n;
    _degisti();
  }

  void rekorKaydet(int seri) {
    if (seri <= rekor) return;
    aktif?.rekor = seri;
    _degisti();
  }

  void puanEkle(int p) {
    _puanYaz(p);
    _gorevDenetle();
    _degisti();
  }

  void _puanYaz(int n) {
    final p = aktif;
    if (p == null) return;
    if (p.puanGunu != gunNo()) {
      p
        ..puanGunu = gunNo()
        ..gunPuani = 0;
    }
    p.puan += n;
    p.gunPuani += n;
  }

  int get bugunkuPuan =>
      aktif?.puanGunu == gunNo() ? aktif!.gunPuani : 0;

  /// Soru, hikâye ve puan görevlerinin bugünkü durumu.
  List<bool> get gorevler => [
        aktif?.soruGunu == gunNo(),
        aktif?.hikayeGunu == gunNo(),
        bugunkuPuan >= 30,
      ];

  /// Üç görev bitince günde bir kez ödül verilir.
  void _gorevDenetle() {
    final p = aktif;
    if (p == null || p.odulGunu == gunNo() || gorevler.contains(false)) return;
    p
      ..odulGunu = gunNo()
      ..gorevSayisi += 1;
    _puanYaz(20);
  }

  void soruCevaplandi(bool dogru) {
    final p = aktif;
    if (p == null || p.soruGunu == gunNo()) return;
    p.soruGunu = gunNo();
    if (dogru) _puanYaz(10);
    _gorevDenetle();
    _degisti();
  }

  void hikayeBitti() {
    aktif?.hikayeGunu = gunNo();
    _gorevDenetle();
    _degisti();
  }

  int kartSayisi(int toplam) {
    final n = 3 + puan ~/ 40 + (aktif?.gorevSayisi ?? 0);
    return n < toplam ? n : toplam;
  }

  void tanitimBitti() {
    tanitildi = true;
    _kayit?.setBool('tanitildi', true);
    notifyListeners();
  }

  void kademeSec(int k, [Profil? p]) {
    (p ?? aktif)?.kademe = k;
    _degisti();
  }

  void favoriDegistir(String ad) {
    final f = aktif?.favoriler;
    if (f == null) return;
    if (!f.remove(ad)) f.add(ad);
    _degisti();
  }
}

class Kapsam extends InheritedNotifier<Durum> {
  const Kapsam({super.key, required Durum durum, required super.child})
      : super(notifier: durum);

  static Durum of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<Kapsam>()!.notifier!;
}
