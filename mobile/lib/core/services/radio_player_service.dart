import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:just_audio/just_audio.dart';

class RadioPlayerService extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _initialized = false;
  bool _playing = false;

  bool get isPlaying => _playing;

  Future<void> _setup() async {
    if (_initialized) return;
    final streamUrl = dotenv.env['RADIO_STREAM_URL'] ?? '';
    if (streamUrl.isNotEmpty) {
      await _audioPlayer.setUrl(streamUrl);
    }
    _initialized = true;
  }

  Future<void> toggle() async {
    await _setup();
    if (_playing) {
      await _audioPlayer.pause();
      _playing = false;
    } else {
      await _audioPlayer.play();
      _playing = true;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
