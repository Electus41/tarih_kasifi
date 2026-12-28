import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

FlutterTts? _tts;
int _sira = 0;

Future<void> _seslendir(String metin) async {
  final no = ++_sira;
  final t = _tts ??= FlutterTts();
  await t.stop();
  await t.setLanguage('tr-TR');
  await t.setSpeechRate(kIsWeb ? 0.95 : 0.45);
  await t.awaitSpeakCompletion(true);
  // Tarayıcılar uzun metni yarıda kesebildiği için cümle cümle okunur.
  for (final cumle in metin.split(RegExp(r'(?<=[.!?])\s+'))) {
    if (no != _sira) return;
    await t.speak(cumle);
  }
}

Future<void> _durdur() async {
  _sira++;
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
