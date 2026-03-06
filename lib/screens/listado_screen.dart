// Importa los widgets de Flutter
import 'package:flutter/material.dart';

// Importa el helper de la base de datos
import '../database/database_helper.dart';

// Importa la pantalla de detalle
import 'detalle_screen.dart';

// Pantalla que muestra la lista de personas
class ListadoScreen extends StatefulWidget {

  const ListadoScreen({super.key});

  @override
  State<ListadoScreen> createState() => _ListadoScreenState();

}

class _ListadoScreenState extends State<ListadoScreen> {

  // Lista donde se guardan las personas
  List personas = [];

  // Carga los datos desde la base de datos
  void cargarDatos() async {

    final data = await DatabaseHelper.instance.getPersonas();

    // Actualiza la lista en pantalla
    setState(() {
      personas = data;
    });

  }

  @override
  void initState() {
    super.initState();

    // Se ejecuta al iniciar la pantalla
    cargarDatos();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Barra superior
      appBar: AppBar(title: const Text("Personas Registradas")),

      body: ListView.builder(

        // Cantidad de personas
        itemCount: personas.length,

        itemBuilder: (context, index) {

          final p = personas[index];

          return ListTile(

            // Muestra nombre y apellido
            title: Text("${p['nombre']} ${p['apellido']}"),

            // Muestra la cédula
            subtitle: Text(p['cedula']),

            // Al tocar abre el detalle
            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetalleScreen(persona: p),
                ),
              );

            },

          );

        },

      ),

    );

  }

}