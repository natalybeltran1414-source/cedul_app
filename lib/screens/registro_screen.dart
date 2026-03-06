// Importa los widgets de Flutter
import 'package:flutter/material.dart';

// Importa el helper de la base de datos
import '../database/database_helper.dart';

// Importa el modelo Persona
import '../models/persona_model.dart';

// Importa el servicio para validar la cédula
import '../services/cedula_validator_service.dart';

// Importa la pantalla de listado
import 'listado_screen.dart';

// Pantalla para registrar personas
class RegistroScreen extends StatefulWidget {

  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();

}

class _RegistroScreenState extends State<RegistroScreen> {

  // Controladores de los campos de texto
  final nombre = TextEditingController();
  final apellido = TextEditingController();
  final cedula = TextEditingController();
  final edad = TextEditingController();
  final ciudad = TextEditingController();

  // Instancia del validador de cédula
  final validator = CedulaValidatorService();

  // Función para guardar una persona
  void guardarPersona() async {

    // Valida la cédula
    if (!validator.validar(cedula.text)) {

      // Muestra mensaje si la cédula es incorrecta
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cédula incorrecta"))
      );

      return;
    }

    // Crea el objeto persona
    Persona persona = Persona(
      nombre: nombre.text,
      apellido: apellido.text,
      cedula: cedula.text,
      edad: int.parse(edad.text),
      ciudad: ciudad.text,
    );

    // Guarda la persona en la base de datos
    await DatabaseHelper.instance.insertPersona(persona);

    // Muestra mensaje de éxito
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Persona guardada"))
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Barra superior
      appBar: AppBar(
        title: const Text("Registro Persona"),
      ),

      body: Padding(

        // Espaciado del contenido
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            // Campo nombre
            TextField(controller: nombre, decoration: const InputDecoration(labelText: "Nombre")),

            // Campo apellido
            TextField(controller: apellido, decoration: const InputDecoration(labelText: "Apellido")),

            // Campo cédula
            TextField(controller: cedula, decoration: const InputDecoration(labelText: "Cédula")),

            // Campo edad
            TextField(controller: edad, decoration: const InputDecoration(labelText: "Edad")),

            // Campo ciudad
            TextField(controller: ciudad, decoration: const InputDecoration(labelText: "Ciudad")),

            const SizedBox(height: 20),

            // Botón para guardar persona
            ElevatedButton(
              onPressed: guardarPersona,
              child: const Text("Guardar"),
            ),

            // Botón para ver los registros
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListadoScreen()),
                );
              },
              child: const Text("Ver Registros"),
            )

          ],

        ),

      ),

    );

  }

}