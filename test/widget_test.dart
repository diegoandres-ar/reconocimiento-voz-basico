// Este es un test básico de widget de Flutter.
//
// Para realizar una interacción con un widget en tu test, usa la utilidad
// WidgetTester en el paquete flutter_test. Por ejemplo, puedes enviar gestos
// de tap y scroll. También puedes usar WidgetTester para encontrar widgets
// hijos en el árbol de widgets, leer texto y verificar que los valores de las
// propiedades del widget sean correctos.

import 'package:flutter_test/flutter_test.dart';

import 'package:sensor_ejemplo/main.dart';

void main() {
  testWidgets('Prueba de smoke de la aplicación', (WidgetTester tester) async {
    // Construye nuestra app y dispara un frame.
    await tester.pumpWidget(const AplicacionPrincipal());

    // Verifica que el título de la aplicación esté presente.
    expect(find.text('Voz a Texto'), findsOneWidget);
  });
}
