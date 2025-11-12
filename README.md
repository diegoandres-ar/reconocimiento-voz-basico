# Aplicación Voz a Texto# Speech to Text App

Aplicación Flutter básica que implementa reconocimiento de voz (Speech to Text) con una arquitectura organizada.

## Estructura del Proyecto## 🏗️ Estructura del Proyecto

````

lib/lib/

├── main.dart                                # Punto de entrada de la aplicación├── main.dart                           # Punto de entrada de la aplicación

├── models/├── models/

│   └── modelo_resultado_voz.dart           # Modelo de datos para resultados│   └── speech_result_model.dart       # Modelo de datos para resultados

├── services/├── services/

│   └── servicio_voz.dart                   # Servicio de reconocimiento de voz│   └── speech_service.dart            # Servicio de reconocimiento de voz

├── ui/└── ui/

│   ├── pages/    ├── pages/

│   │   └── pagina_voz_a_texto.dart         # Página principal    │   └── speech_to_text_page.dart   # Página principal

│   └── widgets/    └── widgets/

│       ├── boton_grabar.dart               # Widget del botón de grabación        ├── record_button.dart         # Widget del botón de grabación

│       └── visualizador_resultado_voz.dart # Widget para mostrar resultados        └── speech_result_display.dart # Widget para mostrar resultados

└── utils/```

    └── constantes.dart                     # Constantes de la aplicación

```## ✨ Características



## Características- ✅ **Reconocimiento de voz** en español (configurable a otros idiomas)

- ✅ **Botón de grabación** animado con estados visuales

- Reconocimiento de voz en español (configurable a otros idiomas)- ✅ **Nivel de confiabilidad** del reconocimiento con indicador visual

- Botón de grabación animado con estados visuales- ✅ **Resultados en tiempo real** (parciales y finales)

- Nivel de confiabilidad del reconocimiento con indicador visual- ✅ **Alternativas detectadas** por el reconocimiento

- Resultados en tiempo real (parciales y finales)- ✅ **Botón para limpiar** y reiniciar

- Alternativas detectadas por el reconocimiento- ✅ **Arquitectura limpia** separada en servicios, modelos y UI

- Botón para limpiar y reiniciar- ✅ **Permisos configurados** para Android e iOS

- Arquitectura limpia separada en servicios, modelos y UI

- Permisos configurados para Android e iOS## 📋 Requisitos

- Código completamente en español

- Flutter SDK >= 3.9.2

## Requisitos- Dart SDK >= 3.9.2

- Android: minSdkVersion 21 o superior

- Flutter SDK >= 3.9.2- iOS: iOS 10.0 o superior

- Dart SDK >= 3.9.2

- Android: minSdkVersion 21 o superior## 🔧 Instalación

- iOS: iOS 10.0 o superior

1. Clonar el repositorio

## Instalación2. Instalar dependencias:



1. Clonar el repositorio```bash

2. Instalar dependencias:flutter pub get

```

```bash

flutter pub get3. Ejecutar la aplicación:

```

```bash

3. Ejecutar la aplicación:flutter run

```

```bash

flutter run## 📱 Permisos

```

### Android

## Permisos

Los siguientes permisos están configurados en `android/app/src/main/AndroidManifest.xml`:

### Android

- `RECORD_AUDIO` - Para grabar audio del micrófono

Los siguientes permisos están configurados en `android/app/src/main/AndroidManifest.xml`:- `INTERNET` - Para el reconocimiento de voz online

- `BLUETOOTH` - Para micrófono bluetooth

- `RECORD_AUDIO` - Para grabar audio del micrófono- `BLUETOOTH_ADMIN` - Administración de bluetooth

- `INTERNET` - Para el reconocimiento de voz online- `BLUETOOTH_CONNECT` - Conexión bluetooth

- `BLUETOOTH` - Para micrófono bluetooth

- `BLUETOOTH_ADMIN` - Administración de bluetooth### iOS

- `BLUETOOTH_CONNECT` - Conexión bluetooth

Los siguientes permisos están configurados en `ios/Runner/Info.plist`:

### iOS

- `NSMicrophoneUsageDescription` - Acceso al micrófono

Los siguientes permisos están configurados en `ios/Runner/Info.plist`:- `NSSpeechRecognitionUsageDescription` - Reconocimiento de voz



- `NSMicrophoneUsageDescription` - Acceso al micrófono## 📦 Dependencias

- `NSSpeechRecognitionUsageDescription` - Reconocimiento de voz

- **speech_to_text**: ^7.0.0 - Reconocimiento de voz

## Dependencias- **permission_handler**: ^11.3.1 - Manejo de permisos



- **speech_to_text**: ^7.0.0 - Reconocimiento de voz## 🎯 Uso

- **permission_handler**: ^11.3.1 - Manejo de permisos

1. **Iniciar grabación**: Presiona el botón azul del micrófono

## Uso2. **Detener grabación**: Presiona el botón rojo (stop)

3. **Ver resultados**: Observa el texto reconocido, nivel de confiabilidad y alternativas

1. **Iniciar grabación**: Presiona el botón azul del micrófono4. **Limpiar**: Presiona el botón "Limpiar" para reiniciar

2. **Detener grabación**: Presiona el botón rojo (stop)

3. **Ver resultados**: Observa el texto reconocido, nivel de confiabilidad y alternativas## 📊 Información Mostrada

4. **Limpiar**: Presiona el botón "Limpiar" para reiniciar

La aplicación muestra:

## Información Mostrada

- **Texto reconocido**: El texto capturado por el reconocimiento de voz

La aplicación muestra:- **Nivel de confiabilidad**: Porcentaje de precisión (0-100%)

  - Verde: Alta confiabilidad (>80%)

- **Texto reconocido**: El texto capturado por el reconocimiento de voz  - Naranja: Media confiabilidad (50-80%)

- **Nivel de confiabilidad**: Porcentaje de precisión (0-100%)  - Rojo: Baja confiabilidad (<50%)

  - Verde: Alta confiabilidad (>80%)- **Estado**: Resultado parcial o final

  - Naranja: Media confiabilidad (50-80%)- **Alternativas**: Otras posibles interpretaciones detectadas

  - Rojo: Baja confiabilidad (<50%)- **Estado de escucha**: Indicador visual cuando está grabando

- **Estado**: Resultado parcial o final

- **Alternativas**: Otras posibles interpretaciones detectadas## 🌍 Idiomas

- **Estado de escucha**: Indicador visual cuando está grabando

Por defecto está configurado para español (`es_ES`). Puedes cambiarlo en:

## Idiomas

```dart

Por defecto está configurado para español (`es_ES`). Puedes cambiarlo en:// lib/ui/pages/speech_to_text_page.dart

localeId: 'es_ES', // Cambiar a es_MX, es_AR, en_US, etc.

```dart```

// lib/ui/pages/pagina_voz_a_texto.dart

idiomaLocal: 'es_ES', // Cambiar a es_MX, es_AR, en_US, etc.## 🎨 Personalización

```

### Cambiar colores

O modificar la constante en:

Edita `lib/main.dart`:

```dart

// lib/utils/constantes.dart```dart

static const String idiomaPrederterminado = 'es_ES';colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),

````

## Personalización### Ajustar tiempo de escucha

### Cambiar coloresEdita `lib/services/speech_service.dart`:

Edita `lib/main.dart`:```dart

listenFor: const Duration(seconds: 30), // Tiempo máximo de escucha

````dartpauseFor: const Duration(seconds: 5),   // Pausa antes de detener

colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),```

````

## 🐛 Solución de Problemas

### Ajustar tiempo de escucha

### El micrófono no funciona

Edita `lib/services/servicio_voz.dart`:

1. Verifica que los permisos estén otorgados

````dart2. En Android, revisa la configuración de permisos de la app

listenFor: const Duration(seconds: 30), // Tiempo máximo de escucha3. En iOS, revisa Ajustes > Privacidad > Micrófono

pauseFor: const Duration(seconds: 5),   // Pausa antes de detener

```### No reconoce voz



O modifica las constantes en `lib/utils/constantes.dart`:1. Verifica tu conexión a internet (necesaria para el reconocimiento)

2. Asegúrate de hablar claro y cerca del micrófono

```dart3. Revisa que el idioma esté configurado correctamente

static const Duration duracionMaximaEscucha = Duration(seconds: 30);

static const Duration duracionPausa = Duration(seconds: 5);## 📄 Licencia

````

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## Solución de Problemas

## 👨‍💻 Desarrollo

### El micrófono no funciona

1. Verifica que los permisos estén otorgados

2. En Android, revisa la configuración de permisos de la app1. **Servicios**: Añadir en `lib/services/`

3. En iOS, revisa Ajustes > Privacidad > Micrófono2. **Modelos**: Añadir en `lib/models/`

4. **UI**: Añadir páginas en `lib/ui/pages/` y widgets en `lib/ui/widgets/`

### No reconoce voz

---

1. Verifica tu conexión a internet (necesaria para el reconocimiento)

2. Asegúrate de hablar claro y cerca del micrófono

3. Revisa que el idioma esté configurado correctamente

## Arquitectura del Código

### Modelos

- **ModeloResultadoVoz**: Almacena los resultados del reconocimiento con palabras reconocidas, nivel de confianza y alternativas

### Servicios

- **ServicioVoz**: Maneja toda la lógica de reconocimiento de voz, permisos e inicialización

### UI - Páginas

- **PaginaVozATexto**: Página principal que coordina todos los componentes

### UI - Widgets

- **BotonGrabar**: Botón circular animado para iniciar/detener grabación
- **VisualizadorResultadoVoz**: Muestra los resultados del reconocimiento con todos los detalles

### Utils

- **Constantes**: Centraliza todas las constantes de configuración de la aplicación
