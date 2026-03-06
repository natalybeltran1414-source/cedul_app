// Importa la librería de Flutter para crear interfaces
import 'package:flutter/material.dart';

// Importa la pantalla de registro
import 'screens/registro_screen.dart';

// Función principal que inicia la aplicación
void main() {
  runApp(const MyApp());
}

// Clase principal de la aplicación
class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Configuración principal de la app
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta el banner de debug
      home: RegistroScreen(), // Pantalla inicial
    );

  }

}