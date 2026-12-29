import 'dart:js_interop';

// web/index.html içindeki, sesleri bellekte hazır tutan oynatıcı.
@JS('tkSes')
external void _tkSes(JSString ad);

void efektHazirla() {}

Future<void> efektOynat(String ad) async => _tkSes(ad.toJS);
