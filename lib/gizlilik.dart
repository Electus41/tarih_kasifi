import 'package:flutter/material.dart';
import 'ortak.dart';

const _maddeler = [
  ('Hesap yok', 'Uygulama ad, soyad, e-posta, telefon ya da konum istemez.'),
  ('Bilgiler cihazında',
      'Takma ad, kız ya da erkek seçimi, kademe, puan, favoriler, cevaplanan sorular, oyun süresi ve ebeveyn ayarları yalnızca bu cihazda saklanır. Uygulama verilerini silince hepsi silinir.'),
  ('İnternet bağlantıları',
      'Tarih kayıtları, ayrıntılı anlatımlar ve müze bilgileri için Vikipedi, OpenStreetMap ve GitHub sunucularına bağlanılır. Bu sunucular, her internet bağlantısında olduğu gibi IP adresini görebilir.'),
  ('Verileri silme',
      'Profil, ebeveyn bölümünden tek tek silinebilir. “Tüm verileri sil” seçeneği cihazdaki bütün kayıtları kaldırır.'),
  ('Sesli okuma', 'Metinler cihazın ya da tarayıcının ses motoruyla okunur.'),
  ('Reklam ve izleme', 'Uygulamada reklam ve izleme aracı yoktur.'),
];

class GizlilikSayfasi extends StatelessWidget {
  const GizlilikSayfasi({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Gizlilik')),
        body: Govde(cocuklar: [
          for (final (baslik, metin) in _maddeler)
            Kart(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(baslik,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(metin, style: const TextStyle(height: 1.5)),
                  ]),
            ),
          const Baslik('Yasal bilgiler'),
          const Text(
              'Günlük kayıtlar ve ayrıntılı anlatımlar: Vikipedi (CC BY-SA 4.0). '
              'Müze verileri: © OpenStreetMap katkıcıları (ODbL).',
              style: TextStyle(color: kSoluk, fontSize: 12, height: 1.5)),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => showLicensePage(
                  context: context, applicationName: 'Tarih Kâşifi'),
              child: const Text('Açık kaynak lisansları'),
            ),
          ),
        ]),
      );
}
