import 'package:flutter/material.dart';
import 'durum.dart';
import 'muze_servisi.dart';
import 'muzeler.dart';
import 'ortak.dart';

const _on = 'damga:';

/// Coğrafi bölgeler; iller Türk alfabesine göre sıralı.
const bolgeler = <String, List<String>>{
  'Marmara': ['Balıkesir', 'Bilecik', 'Bursa', 'Çanakkale', 'Edirne', 'İstanbul', 'Kırklareli', 'Kocaeli', 'Sakarya', 'Tekirdağ', 'Yalova'],
  'Ege': ['Afyonkarahisar', 'Aydın', 'Denizli', 'İzmir', 'Kütahya', 'Manisa', 'Muğla', 'Uşak'],
  'Akdeniz': ['Adana', 'Antalya', 'Burdur', 'Hatay', 'Isparta', 'Kahramanmaraş', 'Mersin', 'Osmaniye'],
  'İç Anadolu': ['Aksaray', 'Ankara', 'Çankırı', 'Eskişehir', 'Karaman', 'Kayseri', 'Kırıkkale', 'Kırşehir', 'Konya', 'Nevşehir', 'Niğde', 'Sivas', 'Yozgat'],
  'Karadeniz': ['Amasya', 'Artvin', 'Bartın', 'Bayburt', 'Bolu', 'Çorum', 'Düzce', 'Giresun', 'Gümüşhane', 'Karabük', 'Kastamonu', 'Ordu', 'Rize', 'Samsun', 'Sinop', 'Tokat', 'Trabzon', 'Zonguldak'],
  'Doğu Anadolu': ['Ağrı', 'Ardahan', 'Bingöl', 'Bitlis', 'Elazığ', 'Erzincan', 'Erzurum', 'Hakkâri', 'Iğdır', 'Kars', 'Malatya', 'Muş', 'Tunceli', 'Van'],
  'Güneydoğu Anadolu': ['Adıyaman', 'Batman', 'Diyarbakır', 'Gaziantep', 'Kilis', 'Mardin', 'Siirt', 'Şanlıurfa', 'Şırnak'],
};

/// [gosterilen] iller bölge başlıkları altında eşit kutularla dizilir.
List<Widget> bolgeKutulari(Iterable<String> gosterilen,
    {required void Function(String il) onTap,
    bool Function(String il)? secili}) {
  final izin = gosterilen.toSet();
  return [
    for (final b in bolgeler.entries)
      if (b.value.any(izin.contains)) ...[
        Baslik(secili == null
            ? b.key
            : '${b.key}  ${b.value.where(secili).length}/${b.value.length}'),
        GridView.count(
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 2.2,
          children: [
            for (final il in b.value.where(izin.contains))
              _IlKutusu(il, secili?.call(il) ?? false, () => onTap(il)),
          ],
        ),
      ],
  ];
}

class _IlKutusu extends StatelessWidget {
  const _IlKutusu(this.il, this.secili, this.onTap);
  final String il;
  final bool secili;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: secili ? kBakir : Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(secili ? '✓ $il' : il,
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: secili ? Colors.white : kMurekkep)),
              ),
            ),
          ),
        ),
      );
}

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
        ...bolgeKutulari(
          iller,
          secili: (il) => d.favoriler.contains('$_on$il'),
          onTap: (il) => dokun(context, d, il),
        ),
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
