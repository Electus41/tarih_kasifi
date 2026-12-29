import 'dart:js_interop';

// Karşılıkları web/index.html içindedir.
@JS('tkIndir')
external void _indir(JSString ad, JSString base64, JSString tur);

@JS('tkDosyaSec')
external JSPromise<JSString> _dosyaSec();

const indirVar = true;

/// Telefonda paylaşım penceresini açar, bilgisayarda dosyayı indirir.
void indir(String ad, String base64, String tur) =>
    _indir(ad.toJS, base64.toJS, tur.toJS);

/// Seçilen metin dosyasının içeriği.
Future<String> dosyaSec() async => (await _dosyaSec().toDart).toDart;
