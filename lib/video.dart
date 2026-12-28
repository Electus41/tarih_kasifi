import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Video yüklenirken (ya da açılamazsa) gösterilen ilk karesi.
Widget videoKaresi(String yol) => ClipRRect(
      key: ValueKey('kare $yol'),
      borderRadius: BorderRadius.circular(28),
      child: AspectRatio(
        aspectRatio: 854 / 480,
        child: Image.asset(yol.replaceFirst('.mp4', '.jpg'), fit: BoxFit.cover),
      ),
    );

/// Sahne videosunu sessiz oynatır; hazır olana dek ya da açılamazsa
/// [yedek] çizimi gösterir. Bittiğinde dokununca yeniden oynar.
class VideoSahne extends StatefulWidget {
  const VideoSahne({super.key, required this.yol, required this.yedek});
  final String yol;
  final Widget yedek;

  @override
  State<VideoSahne> createState() => _VideoSahneState();
}

class _VideoSahneState extends State<VideoSahne> {
  VideoPlayerController? video;

  @override
  void initState() {
    super.initState();
    ac();
  }

  Future<void> ac() async {
    final v = VideoPlayerController.asset(widget.yol);
    try {
      await v.initialize();
      // Tarayıcılar yalnızca sessiz videonun kendiliğinden oynamasına izin verir.
      await v.setVolume(0);
      if (!mounted) {
        await v.dispose();
        return;
      }
      setState(() => video = v);
      await v.play();
    } catch (_) {
      await v.dispose();
    }
  }

  Future<void> yenidenOynat() async {
    await video!.seekTo(Duration.zero);
    await video!.play();
  }

  @override
  void dispose() {
    video?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = video;
    if (v == null) return widget.yedek;
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: GestureDetector(
        onTap: yenidenOynat,
        child: AspectRatio(
            aspectRatio: v.value.aspectRatio, child: VideoPlayer(v)),
      ),
    );
  }
}

// Testlerde video eklentisi olmadığı için değiştirilebilir.
Widget Function(String yol, Widget yedek) videoKur = (yol, yedek) =>
    VideoSahne(key: ValueKey(yol), yol: yol, yedek: yedek);
