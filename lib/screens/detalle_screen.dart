// Importa los widgets de Flutter
import 'package:flutter/material.dart';

// Importa el helper de la base de datos
import '../database/database_helper.dart';

// Pantalla que muestra el detalle de una persona
class DetalleScreen extends StatelessWidget {

  // Recibe los datos de la persona
  final Map persona;

  // Constructor de la pantalla
  const DetalleScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Barra superior de la pantalla
      appBar: AppBar(title: const Text("Detalle Persona")),

      body: Padding(

        // Espaciado alrededor del contenido
        padding: const EdgeInsets.all(20),

        child: Column(

          // Alinea el contenido a la izquierda
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Muestra nombre y apellido
            Text("Nombre: ${persona['nombre']} ${persona['apellido']}"),

            // Muestra la cédula
            Text("Cédula: ${persona['cedula']}"),

            // Muestra la edad
            Text("Edad: ${persona['edad']}"),

            // Muestra la ciudad
            Text("Ciudad: ${persona['ciudad']}"),

            const SizedBox(height: 20),

            // Botón para eliminar la persona
            ElevatedButton(

              onPressed: () async {

                // Elimina el registro de la base de datos
                await DatabaseHelper.instance.deletePersona(persona['id']);

                // Regresa a la pantalla anterior
                Navigator.pop(context);

              },

              child: const Text("Eliminar"),

            )

          ],

        ),

      ),

    );

  }

}