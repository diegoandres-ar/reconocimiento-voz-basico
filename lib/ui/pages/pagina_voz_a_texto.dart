import 'package:flutter/material.dart';
import 'package:sensor_ejemplo/services/servicio_voz.dart';
import 'package:sensor_ejemplo/models/modelo_resultado_voz.dart';
import 'package:sensor_ejemplo/ui/widgets/boton_grabar.dart';
import 'package:sensor_ejemplo/ui/widgets/visualizador_resultado_voz.dart';
import 'package:speech_to_text/speech_recognition_result.dart';

class PaginaVozATexto extends StatefulWidget {
  const PaginaVozATexto({super.key});

  @override
  State<PaginaVozATexto> createState() => _PaginaVozATextoState();
}

class _PaginaVozATextoState extends State<PaginaVozATexto> {
  final ServicioVoz _servicioVoz = ServicioVoz();
  ModeloResultadoVoz _resultadoActual = ModeloResultadoVoz.vacio();
  bool _estaInicializado = false;
  bool _estaEscuchando = false;
  String _mensajeError = '';

  @override
  void initState() {
    super.initState();
    _inicializarVoz();
  }

  Future<void> _inicializarVoz() async {
    final inicializado = await _servicioVoz.inicializar();
    setState(() {
      _estaInicializado = inicializado;
      if (!inicializado) {
        _mensajeError = 'No se pudo inicializar el reconocimiento de voz';
      }
    });
  }

  void _alRecibirResultadoVoz(SpeechRecognitionResult resultado) {
    setState(() {
      _resultadoActual = ModeloResultadoVoz(
        palabrasReconocidas: resultado.recognizedWords,
        confianza: resultado.confidence,
        resultadoFinal: resultado.finalResult,
        palabrasAlternativas: resultado.alternates
            .map((alt) => alt.recognizedWords)
            .toList(),
      );
    });
  }

  Future<void> _iniciarEscucha() async {
    if (!_estaInicializado) {
      setState(() {
        _mensajeError = 'El servicio no está inicializado';
      });
      return;
    }

    setState(() {
      _mensajeError = '';
      _estaEscuchando = true;
    });

    await _servicioVoz.iniciarEscucha(
      alObtenerResultado: _alRecibirResultadoVoz,
      idiomaLocal: 'es_ES',
    );
  }

  Future<void> _detenerEscucha() async {
    await _servicioVoz.detenerEscucha();
    setState(() {
      _estaEscuchando = false;
    });
  }

  void _limpiarResultados() {
    setState(() {
      _resultadoActual = ModeloResultadoVoz.vacio();
      _mensajeError = '';
    });
  }

  void _alternarEscucha() {
    if (_estaEscuchando) {
      _detenerEscucha();
    } else {
      _iniciarEscucha();
    }
  }

  @override
  void dispose() {
    _servicioVoz.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voz a Texto'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _construirTarjetaEstado(),
            const SizedBox(height: 20),

            BotonGrabar(
              estaEscuchando: _estaEscuchando,
              estaHabilitado: _estaInicializado,
              alPresionar: _alternarEscucha,
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _resultadoActual.palabrasReconocidas.isEmpty
                  ? null
                  : _limpiarResultados,
              icon: const Icon(Icons.clear),
              label: const Text('Limpiar'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            const SizedBox(height: 20),

            if (_mensajeError.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _mensajeError,
                  style: TextStyle(color: Colors.red[900]),
                  textAlign: TextAlign.center,
                ),
              ),

            const SizedBox(height: 20),

            Expanded(
              child: VisualizadorResultadoVoz(
                resultado: _resultadoActual,
                estaEscuchando: _estaEscuchando,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirTarjetaEstado() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  _estaInicializado ? Icons.check_circle : Icons.error,
                  color: _estaInicializado ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  _estaInicializado
                      ? 'Servicio inicializado'
                      : 'Servicio no disponible',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            if (_estaInicializado) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    _estaEscuchando ? Icons.mic : Icons.mic_off,
                    color: _estaEscuchando ? Colors.red : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _estaEscuchando ? 'Escuchando...' : 'En espera',
                    style: TextStyle(
                      color: _estaEscuchando ? Colors.red : Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
