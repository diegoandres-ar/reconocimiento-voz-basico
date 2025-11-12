class Constantes {
  static const String idiomaPrederterminado = 'es_ES';
  static const Duration duracionMaximaEscucha = Duration(seconds: 30);
  static const Duration duracionPausa = Duration(seconds: 5);

  static const double umbralConfianzaAlta = 0.8;
  static const double umbralConfianzaMedia = 0.5;

  static const Map<String, String> idiomasDisponibles = {
    'es_ES': 'Español (España)',
    'es_MX': 'Español (México)',
    'es_AR': 'Español (Argentina)',
    'en_US': 'English (US)',
    'en_GB': 'English (UK)',
  };

  static const String tituloAplicacion = 'Voz a Texto';
  static const String permisoDenegadoMicrofono =
      'Se necesita permiso de micrófono para usar esta función';
  static const String servicioNoInicializado =
      'El servicio de reconocimiento de voz no está disponible';
  static const String mensajeIniciarGrabacion =
      'Presiona el botón para comenzar\na grabar tu voz';
}
