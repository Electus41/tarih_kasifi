import 'package:audioplayers/audioplayers.dart';

const _adlar = ['dogru', 'yanlis', 'basari'];
Map<String, AudioPlayer>? _calarlar;
Future<void>? _yukleme;

/// Her ses kendi oynatıcısında önceden yüklenir; çalarken beklenmez.
Future<void> _yukle() async {
  final hepsi = _calarlar = {for (final ad in _adlar) ad: AudioPlayer()};
  for (final e in hepsi.entries) {
    await e.value.setReleaseMode(ReleaseMode.stop);
    await e.value.setSource(AssetSource('sesler/${e.key}.wav'));
  }
}

void efektHazirla() => (_yukleme ??= _yukle()).ignore();

Future<void> efektOynat(String ad) async {
  await (_yukleme ??= _yukle());
  final c = _calarlar![ad]!;
  await c.stop();
  await c.resume();
}
