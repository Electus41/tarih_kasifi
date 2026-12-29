import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'durum.dart';
import 'kasif.dart';
import 'ortak.dart';
import 'rapor.dart';
import 'yedek.dart';
import 'veri.dart';

/// Takma ad, kız/erkek ve kademe soran form (ilk açılış ve yeni profil).
class ProfilFormu extends StatefulWidget {
  const ProfilFormu({super.key, required this.tamam, this.dugme = 'Başla'});
  final void Function(String ad, int kademe, bool kiz) tamam;
  final String dugme;

  @override
  State<ProfilFormu> createState() => _ProfilFormuState();
}

class _ProfilFormuState extends State<ProfilFormu> {
  final ad = TextEditingController();
  int? kademe;
  bool? kiz;

  @override
  void dispose() {
    ad.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextField(
          key: const Key('adKutusu'),
          controller: ad,
          maxLength: 16,
          decoration: const InputDecoration(
              hintText: 'Takma adın', counterText: ''),
          onChanged: (_) => setState(() {}),
        ),
        const Baslik('Kâşifin kim olsun?'),
        KasifSecimi(kiz: kiz, secildi: (k) => setState(() => kiz = k)),
        const Baslik('Kaçıncı kademedesin?'),
        SegmentedButton<int>(
          emptySelectionAllowed: true,
          segments: [
            for (var i = 0; i < kademeler.length; i++)
              ButtonSegment(value: i, label: Text(kademeler[i])),
          ],
          selected: {if (kademe != null) kademe!},
          onSelectionChanged: (s) => setState(() => kademe = s.firstOrNull),
        ),
        const SizedBox(height: 18),
        FilledButton(
          onPressed: ad.text.trim().isEmpty || kademe == null || kiz == null
              ? null
              : () => widget.tamam(ad.text.trim(), kademe!, kiz!),
          child: Text(widget.dugme),
        ),
      ]);
}

/// İlk açılış ekranı.
class Karsilama extends StatelessWidget {
  const Karsilama({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Govde(cocuklar: [
          const SizedBox(height: 16),
          const Center(child: Logo(boyut: 72)),
          const SizedBox(height: 14),
          const Text('Tarih Kâşifi’ne hoş geldin!',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: kMurekkep,
                  fontSize: 24,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 22),
          ProfilFormu(tamam: Kapsam.of(context).profilEkle),
          const SizedBox(height: 14),
          const Text('Bu bilgiler yalnızca bu cihazda kalır.',
              textAlign: TextAlign.center,
              style: TextStyle(color: kSoluk, fontSize: 12)),
        ]),
      );
}

/// Dört haneli PIN kutusu.
class PinKutusu extends StatelessWidget {
  const PinKutusu({super.key, required this.ipucu, required this.girildi});
  final String ipucu;
  final ValueChanged<String> girildi;

  @override
  Widget build(BuildContext context) => TextField(
        key: const Key('pinKutusu'),
        obscureText: true,
        maxLength: 4,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(hintText: ipucu, counterText: ''),
        onChanged: (v) {
          if (v.length == 4) girildi(v);
        },
      );
}

/// PIN ile korunan ebeveyn bölümü.
class EbeveynSayfasi extends StatefulWidget {
  const EbeveynSayfasi({super.key});

  @override
  State<EbeveynSayfasi> createState() => _EbeveynSayfasiState();
}

class _EbeveynSayfasiState extends State<EbeveynSayfasi> {
  bool acik = false, ekleniyor = false;
  String? ilk; // Yeni PIN'in ilk yazılışı.
  String hata = '';
  int deneme = 0; // PIN kutusunu temizlemek için.

  void pinGirildi(String v) {
    final d = Kapsam.of(context);
    setState(() {
      deneme++;
      hata = '';
      if (d.pin.isNotEmpty) {
        acik = v == d.pin;
        if (!acik) hata = 'PIN yanlış.';
      } else if (ilk == null) {
        ilk = v;
      } else if (ilk == v) {
        d.pinSec(v);
        acik = true;
      } else {
        ilk = null;
        hata = 'PIN’ler aynı değil, baştan yaz.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Ebeveyn Bölümü')),
      body: Govde(cocuklar: acik ? ayarlar(d) : giris(d)),
    );
  }

  List<Widget> giris(Durum d) {
    final ipucu = d.pin.isNotEmpty
        ? 'PIN'
        : ilk == null
            ? 'Yeni 4 haneli PIN'
            : 'PIN’i tekrar yaz';
    return [
      const SizedBox(height: 20),
      const Icon(Icons.lock_outline, size: 56, color: kMurekkep),
      const SizedBox(height: 16),
      PinKutusu(key: ValueKey(deneme), ipucu: ipucu, girildi: pinGirildi),
      const SizedBox(height: 10),
      Text(hata.isEmpty ? 'Bu bölüm anne ve babalar için.' : hata,
          textAlign: TextAlign.center,
          style: TextStyle(color: hata.isEmpty ? kSoluk : kBakir)),
    ];
  }

  List<Widget> ayarlar(Durum d) => [
        const Baslik('Günlük süre sınırı'),
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (final dk in const [0, 15, 30, 60, 90])
            ChoiceChip(
              label: Text(dk == 0 ? 'Sınırsız' : '$dk dk'),
              selected: d.sinir == dk,
              onSelected: (_) => d.sinirSec(dk),
            ),
        ]),
        const Baslik('Yedekleme'),
        Satir(
          baslik: 'Yedek al ya da geri yükle',
          alt: 'Puanlar kaybolmasın',
          ikon: Icons.cloud_download_outlined,
          onTap: () => git(context, const YedekSayfasi()),
        ),
        const Baslik('Okul Köşesi'),
        Kart(
          child: Row(children: [
            const Expanded(
                child: Text('Menüde Okul bölümü görünsün')),
            Switch(value: !d.okulGizli, onChanged: d.okulSec),
          ]),
        ),
        const Baslik('Çocuk profilleri'),
        for (var i = 0; i < d.profiller.length; i++) profilKarti(d, i),
        if (ekleniyor)
          Kart(
            child: ProfilFormu(
              dugme: 'Profili ekle',
              tamam: (ad, kademe, kiz) {
                d.profilEkle(ad, kademe, kiz);
                setState(() => ekleniyor = false);
              },
            ),
          )
        else
          OutlinedButton.icon(
            onPressed: () => setState(() => ekleniyor = true),
            icon: const Icon(Icons.person_add_alt),
            label: const Text('Profil ekle'),
          ),
        TextButton(
          onPressed: () {
            d.pinSec('');
            setState(() {
              acik = false;
              ilk = null;
              hata = '';
            });
          },
          child: const Text('PIN’i değiştir'),
        ),
        TextButton(
          onPressed: () => hepsiniSilOnayi(d),
          child: const Text('Tüm verileri sil',
              style: TextStyle(color: kBakir)),
        ),
      ];

  Widget profilKarti(Durum d, int i) {
    final p = d.profiller[i];
    final dakika = p.sureGunu == gunNo() ? p.saniye ~/ 60 : 0;
    return Kart(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
            child: Text(p.ad,
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w800)),
          ),
          if (d.profiller.length > 1)
            IconButton(
              tooltip: 'Profili sil',
              icon: const Icon(Icons.delete_outline, color: kBakir),
              onPressed: () => silOnayi(d, i),
            ),
        ]),
        Text(
            '${p.puan} puan • ${p.seri} günlük seri • bugün $dakika dk',
            style: const TextStyle(color: kSoluk)),
        const SizedBox(height: 10),
        SegmentedButton<int>(
          segments: [
            for (var k = 0; k < kademeler.length; k++)
              ButtonSegment(value: k, label: Text(kademeler[k])),
          ],
          selected: {p.kademe},
          onSelectionChanged: (s) => d.kademeSec(s.first, p),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => git(context, RaporSayfasi(profil: p)),
          icon: const Icon(Icons.insights),
          label: const Text('Raporu gör'),
        ),
      ]),
    );
  }

  Future<void> hepsiniSilOnayi(Durum d) async {
    final evet = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Tüm veriler silinsin mi?'),
        content: const Text(
            'Bütün profiller, puanlar ve ayarlar bu cihazdan kalıcı olarak silinir.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Vazgeç')),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Hepsini sil')),
        ],
      ),
    );
    if (evet != true || !mounted) return;
    Navigator.popUntil(context, (r) => r.isFirst);
    await d.herSeyiSil();
  }

  Future<void> silOnayi(Durum d, int i) async {
    final evet = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('${d.profiller[i].ad} silinsin mi?'),
        content: const Text('Puanı ve kaydettikleri geri getirilemez.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Vazgeç')),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Sil')),
        ],
      ),
    );
    if (evet == true) d.profilSil(i);
  }
}

/// Günlük süre dolunca uygulamanın üstünü kapatan ekran.
class SureKilidi extends StatefulWidget {
  const SureKilidi({super.key});

  @override
  State<SureKilidi> createState() => _SureKilidiState();
}

class _SureKilidiState extends State<SureKilidi> {
  int deneme = 0;
  bool yanlis = false;

  @override
  Widget build(BuildContext context) {
    final d = Kapsam.of(context);
    return Scaffold(
      body: Govde(cocuklar: [
        const SizedBox(height: 60),
        const Icon(Icons.bedtime_outlined, size: 80, color: kMor),
        const SizedBox(height: 14),
        const Text('Bugünlük bu kadar!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        const Text('Yarın yeni keşifler seni bekliyor.',
            textAlign: TextAlign.center, style: TextStyle(color: kSoluk)),
        const SizedBox(height: 30),
        PinKutusu(
          key: ValueKey(deneme),
          ipucu: 'Ebeveyn PIN’i ile 15 dk ekle',
          girildi: (v) {
            if (v == d.pin) {
              d.ekSureVer(15);
            } else {
              setState(() {
                deneme++;
                yanlis = true;
              });
            }
          },
        ),
        if (yanlis)
          const Text('PIN yanlış.',
              textAlign: TextAlign.center, style: TextStyle(color: kBakir)),
      ]),
    );
  }
}
