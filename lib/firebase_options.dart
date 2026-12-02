// MARCADOR DE POSICIÓN.
//
// Este archivo lo REEMPLAZA el comando `flutterfire configure` (Parte B del
// laboratorio). Existe solo para que el proyecto compile en modo simulado
// antes de configurar Firebase. No escribas claves aquí a mano.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => throw UnsupportedError(
        'Firebase no está configurado. Ejecuta «flutterfire configure» '
        'o usa el modo simulado (--dart-define=AGENTE=simulado).',
      );
}
