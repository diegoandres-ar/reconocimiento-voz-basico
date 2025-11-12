import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:permission_handler/permission_handler.dart';

class ServicioVoz {
  final SpeechToText _speechToText = SpeechToText();
  bool _estaInicializado = false;

  bool get estaInicializado => _estaInicializado;

  bool get estaDisponible => _speechToText.isAvailable;

  bool get estaEscuchando => _speechToText.isListening;

  Future<bool> inicializar() async {
    try {
      final permisoMicrofono = await Permission.microphone.request();
      final permisoVoz = await Permission.speech.request();

      if (permisoMicrofono.isDenied || permisoVoz.isDenied) {
        return false;
      }

      _estaInicializado = await _speechToText.initialize(
        onError: (error) => {},
        onStatus: (status) => {},
      );

      return _estaInicializado;
    } catch (e) {
      return false;
    }
  }

  Future<List<LocaleName>> obtenerIdiomas() async {
    if (!_estaInicializado) return [];
    return await _speechToText.locales();
  }

  Future<void> iniciarEscucha({
    required Function(SpeechRecognitionResult) alObtenerResultado,
    String idiomaLocal = 'es_ES',
  }) async {
    if (!_estaInicializado) {
      return;
    }

    await _speechToText.listen(
      onResult: alObtenerResultado,
      localeId: idiomaLocal,
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.confirmation,
        cancelOnError: false,
        partialResults: true,
        autoPunctuation: true,
        enableHapticFeedback: true,
      ),
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 5),
    );
  }

  Future<void> detenerEscucha() async {
    await _speechToText.stop();
  }

  Future<void> cancelar() async {
    await _speechToText.cancel();
  }

  void dispose() {
    _speechToText.cancel();
  }
}
