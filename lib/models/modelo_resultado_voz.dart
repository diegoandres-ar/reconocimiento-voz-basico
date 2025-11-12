/// Modelo para almacenar los resultados del reconocimiento de voz
class ModeloResultadoVoz {
  final String palabrasReconocidas;
  final double confianza;
  final bool resultadoFinal;
  final List<String> palabrasAlternativas;

  ModeloResultadoVoz({
    required this.palabrasReconocidas,
    required this.confianza,
    required this.resultadoFinal,
    this.palabrasAlternativas = const [],
  });

  /// Crea una instancia vacía
  factory ModeloResultadoVoz.vacio() {
    return ModeloResultadoVoz(
      palabrasReconocidas: '',
      confianza: 0.0,
      resultadoFinal: false,
      palabrasAlternativas: [],
    );
  }

  /// Convierte el modelo a un mapa
  Map<String, dynamic> aMapa() {
    return {
      'palabrasReconocidas': palabrasReconocidas,
      'confianza': confianza,
      'resultadoFinal': resultadoFinal,
      'palabrasAlternativas': palabrasAlternativas,
    };
  }

  /// Crea una copia con valores modificados
  ModeloResultadoVoz copiarCon({
    String? palabrasReconocidas,
    double? confianza,
    bool? resultadoFinal,
    List<String>? palabrasAlternativas,
  }) {
    return ModeloResultadoVoz(
      palabrasReconocidas: palabrasReconocidas ?? this.palabrasReconocidas,
      confianza: confianza ?? this.confianza,
      resultadoFinal: resultadoFinal ?? this.resultadoFinal,
      palabrasAlternativas: palabrasAlternativas ?? this.palabrasAlternativas,
    );
  }

  @override
  String toString() {
    return 'ModeloResultadoVoz(palabras: $palabrasReconocidas, confianza: ${(confianza * 100).toStringAsFixed(1)}%, final: $resultadoFinal)';
  }
}
