import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

FlutterTts? _tts;
Future<void>? _hazirlik;
int _sira = 0;
bool _konusuyor = false;

Future<void> _hazirla() async {
  final t = _tts = FlutterTts();
  await t.setLanguage('tr-TR');
  await t.setSpeechRate(kIsWeb ? 0.95 : 0.45);
  await t.awaitSpeakCompletion(true);
}

Future<void> _seslendir(String metin) async {
  final no = ++_sira;
  try {
    // Ayarlar bir kez yapılır; "Dinle" düğmesi sayfa açılırken hazırlar.
    await (_hazirlik ??= _hazirla());
  } catch (_) {
    _hazirlik = null;
    rethrow;
  }
  final t = _tts!;
  if (_konusuyor) await t.stop();
  _konusuyor = true;
  // Tarayıcılar uzun metni yarıda kesebildiği için cümle cümle okunur.
  for (final cumle in metin.split(RegExp(r'(?<=[.!?])\s+'))) {
    if (no != _sira) return;
    await t.speak(cumle);
  }
  if (no == _sira) _konusuyor = false;
}

Future<void> _durdur() async {
  _sira++;
  _konusuyor = false;
  await _tts?.stop();
}

// Testlerde sahte ses kullanabilmek için değiştirilebilir.
Future<void> Function(String metin) seslendir = _seslendir;
Future<void> Function() sesDurdur = _durdur;

/// Metni Türkçe okutan "Dinle" düğmesi.
class SesDugmesi extends StatefulWidget {
  const SesDugmesi(this.metin, {super.key});
  final String metin;

  @override
  State<SesDugmesi> createState() => _SesDugmesiState();
}

class _SesDugmesiState extends State<SesDugmesi> {
  bool okuyor = false;

  @override
  void initState() {
    super.initState();
    if (identical(seslendir, _seslendir)) {
      (_hazirlik ??= _hazirla()).catchError((Object _) {
        _hazirlik = null;
      });
    }
  }

  Future<void> degistir() async {
    if (okuyor) {
      setState(() => okuyor = false);
      await sesDurdur();
      return;
    }
    setState(() => okuyor = true);
    try {
      await seslendir(widget.metin);
    } catch (_) {
      // Cihazda ses motoru yoksa düğme eski hâline döner.
    }
    if (mounted) setState(() => okuyor = false);
  }

  @override
  void dispose() {
    if (okuyor) sesDurdur();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: degistir,
          icon: Icon(okuyor ? Icons.stop_circle : Icons.volume_up),
          label: Text(okuyor ? 'Durdur' : 'Dinle'),
        ),
      );
}
