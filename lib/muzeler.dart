import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'ortak.dart';
import 'veri.dart';

class MuzeEkrani extends StatefulWidget {
  const MuzeEkrani({super.key});

  @override
  State<MuzeEkrani> createState() => _MuzeEkraniState();
}

class _MuzeEkraniState extends State<MuzeEkrani> {
  String q = '';

  Future<void> haritadaAc(String yer) => launchUrl(
      Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': yer}),
      mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) => Govde(cocuklar: [
        const Baslik('İllere Göre Müzeler'),
        TextField(
          key: const Key('ilKutusu'),
          decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search), hintText: 'İl ara'),
          onChanged: (v) => setState(() => q = kucuk(v.trim())),
        ),
        const SizedBox(height: 8),
        const Text('Gitmeden önce müzenin açık olduğunu kontrol et.',
            style: TextStyle(color: kSoluk, fontSize: 12)),
        const SizedBox(height: 10),
        for (final il in muzeler.entries.where((e) => kucuk(e.key).contains(q)))
          Card(
            color: Colors.white,
            child: ExpansionTile(
              key: PageStorageKey('${il.key}-${q.length > 2}'),
              initiallyExpanded: q.length > 2,
              shape: const Border(),
              leading: const Icon(Icons.location_city, color: kYesil),
              title: Text(il.key,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${il.value.length} müze'),
              children: [
                for (final m in il.value)
                  ListTile(
                    title: Text(m),
                    trailing: IconButton(
                      tooltip: 'Haritada aç',
                      icon: const Icon(Icons.map_outlined, color: kBakir),
                      onPressed: () => haritadaAc('$m, ${il.key}'),
                    ),
                  ),
              ],
            ),
          ),
      ]);
}
