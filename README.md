# Agente de tareas — PROYECTO BASE (Guía de Laboratorio 12)

Este proyecto ya compila y se ejecuta, pero el asistente todavía **no sabe decidir ni actuar**:
tu trabajo es completar las piezas del agente siguiendo la Guía 12.

> Antes de empezar: `flutter create . --platforms=android,ios` (genera las carpetas nativas) y
> `flutter pub get`.

## Qué ya está hecho

| Capa | Archivos | Guía |
|---|---|---|
| Configuración | `pubspec.yaml`, `analysis_options.yaml` | Parte A |
| Dominio y datos | `lib/dominio/*`, `lib/datos/repositorio_memoria.dart` | Parte B (léelos) |
| Contrato de herramienta | `lib/agente/herramienta.dart` | Paso 11 (analízalo) |
| Mensajes y contrato del modelo | `lib/agente/mensajes.dart`, `lib/agente/modelo_agente.dart` | Paso 14 |
| Estado e interfaz | `lib/estado/providers.dart`, `lib/pantallas/*`, `lib/app.dart`, `lib/main.dart` | Pasos 18–20 |
| Conexión con Gemini | `lib/ia/gemini_modelo_agente.dart` | Parte G |
| Pruebas | `test/*` (28 pruebas: son tu criterio de terminado) | — |

## Qué te toca completar (busca `TODO`)

| Orden | Archivo | Qué hacer | Listo cuando pasa |
|---|---|---|---|
| 1 | `lib/agente/herramientas_tareas.dart` | Descripción, parámetros y `preparar` de 7 herramientas (`obtener_fecha_actual` es el ejemplo resuelto) | `flutter test test/herramientas_test.dart` y `test/declaraciones_gemini_test.dart` |
| 2 | `lib/agente/agente.dart` | El bucle agéntico (`enviar`) y `_ejecutar` con confirmación | `flutter test test/agente_test.dart` |
| 3 | `lib/ia/modelo_simulado.dart` | El encadenamiento en `_continuar` (buscar → actuar, o preguntar si hay varias) | `flutter test test/modelo_simulado_test.dart` |

Al terminar cada archivo, borra la línea `// ignore_for_file: …` de su encabezado y ejecuta
`flutter analyze`: no debe quedar ningún aviso.

## Cómo saber dónde vas

```bash
flutter test            # al inicio fallan casi todas: es lo esperado
flutter run             # modo simulado: verás «todavía no está implementada» o «TODO»
```

Cuando las 28 pruebas pasen, continúa con la Parte G (Gemini) y la Parte H (evaluación de
decisiones). Recuerda: la calificación no depende de que el código funcione, sino también de la
justificación del catálogo (pasos 9 y 10), la tabla de escenarios (paso 26) y la prueba de
límites (paso 28).
