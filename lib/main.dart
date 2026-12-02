import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'agente/modelo_agente.dart';
import 'app.dart';
import 'datos/repositorio_memoria.dart';
import 'dominio/fechas.dart';
import 'estado/providers.dart';
import 'firebase_options.dart';
import 'ia/gemini_modelo_agente.dart';
import 'ia/modelo_simulado.dart';

/// Modo del agente:
///   flutter run                                   → simulado (sin internet)
///   flutter run --dart-define=AGENTE=gemini       → Gemini con Firebase AI Logic
const modo = String.fromEnvironment('AGENTE', defaultValue: 'simulado');

/// Revisa en la documentación de Firebase AI Logic qué modelos están
/// disponibles y cámbialo sin tocar el código: --dart-define=GEMINI_MODEL=...
const nombreModelo = String.fromEnvironment('GEMINI_MODEL', defaultValue: 'gemini-3.8-flash');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final ModeloAgente modelo;
  if (modo == 'gemini') {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    modelo = GeminiModeloAgente(nombreModelo: nombreModelo);
  } else {
    modelo = ModeloSimulado();
  }

  final repositorio = RepositorioMemoria(tareasDeEjemplo(soloFecha(DateTime.now())));

  runApp(
    ProviderScope(
      overrides: [
        repositorioProvider.overrideWithValue(repositorio),
        modeloAgenteProvider.overrideWithValue(modelo),
        modoAgenteProvider.overrideWithValue(modo),
      ],
      child: const AgenteTareasApp(),
    ),
  );
}
