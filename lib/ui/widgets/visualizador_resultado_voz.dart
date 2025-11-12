import 'package:flutter/material.dart';
import 'package:sensor_ejemplo/models/modelo_resultado_voz.dart';

class VisualizadorResultadoVoz extends StatelessWidget {
  final ModeloResultadoVoz resultado;
  final bool estaEscuchando;

  const VisualizadorResultadoVoz({
    super.key,
    required this.resultado,
    required this.estaEscuchando,
  });

  @override
  Widget build(BuildContext context) {
    if (resultado.palabrasReconocidas.isEmpty && !estaEscuchando) {
      return _construirEstadoVacio();
    }

    return SingleChildScrollView(
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Resultado del Reconocimiento',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 24),

              _construirSeccion(
                icono: Icons.text_fields,
                titulo: 'Texto Reconocido',
                hijo: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    resultado.palabrasReconocidas.isEmpty
                        ? 'Esperando...'
                        : resultado.palabrasReconocidas,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              _construirSeccion(
                icono: Icons.analytics,
                titulo: 'Nivel de Confiabilidad',
                hijo: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${(resultado.confianza * 100).toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _obtenerColorConfianza(resultado.confianza),
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: resultado.confianza,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _obtenerColorConfianza(resultado.confianza),
                      ),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _obtenerEtiquetaConfianza(resultado.confianza),
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              _construirSeccion(
                icono: Icons.info_outline,
                titulo: 'Estado',
                hijo: Row(
                  children: [
                    Icon(
                      resultado.resultadoFinal
                          ? Icons.check_circle
                          : Icons.pending,
                      color: resultado.resultadoFinal
                          ? Colors.green
                          : Colors.orange,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      resultado.resultadoFinal
                          ? 'Resultado Final'
                          : 'Resultado Parcial',
                      style: TextStyle(
                        color: resultado.resultadoFinal
                            ? Colors.green
                            : Colors.orange,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              if (resultado.palabrasAlternativas.isNotEmpty) ...[
                const SizedBox(height: 16),
                _construirSeccion(
                  icono: Icons.alt_route,
                  titulo: 'Alternativas Detectadas',
                  hijo: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: resultado.palabrasAlternativas
                        .take(3)
                        .map(
                          (alternativa) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.arrow_right, size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    alternativa,
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],

              if (estaEscuchando) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red[200]!),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.red[700]!,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Escuchando activamente...',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirSeccion({
    required IconData icono,
    required String titulo,
    required Widget hijo,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icono, size: 20, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              titulo,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 8),
        hijo,
      ],
    );
  }

  Widget _construirEstadoVacio() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.mic_none, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Presiona el botón para comenzar\na grabar tu voz',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Color _obtenerColorConfianza(double confianza) {
    if (confianza >= 0.8) return Colors.green;
    if (confianza >= 0.5) return Colors.orange;
    return Colors.red;
  }

  String _obtenerEtiquetaConfianza(double confianza) {
    if (confianza >= 0.8) return 'Alta confiabilidad';
    if (confianza >= 0.5) return 'Confiabilidad media';
    return 'Baja confiabilidad';
  }
}
