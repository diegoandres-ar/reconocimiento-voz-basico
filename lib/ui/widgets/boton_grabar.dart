import 'package:flutter/material.dart';

class BotonGrabar extends StatelessWidget {
  final bool estaEscuchando;
  final bool estaHabilitado;
  final VoidCallback alPresionar;

  const BotonGrabar({
    super.key,
    required this.estaEscuchando,
    required this.estaHabilitado,
    required this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          if (estaEscuchando)
            BoxShadow(
              color: Colors.red.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
        ],
      ),
      child: FloatingActionButton.large(
        onPressed: estaHabilitado ? alPresionar : null,
        backgroundColor: estaEscuchando ? Colors.red : Colors.blue,
        child: Icon(
          estaEscuchando ? Icons.stop : Icons.mic,
          size: 48,
          color: Colors.white,
        ),
      ),
    );
  }
}
