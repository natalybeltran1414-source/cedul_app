// Clase que representa una persona
class Persona {

  // Atributos de la persona
  final int? id;
  final String nombre;
  final String apellido;
  final String cedula;
  final int edad;
  final String ciudad;

  // Constructor de la clase Persona
  Persona({
    this.id,
    required this.nombre,
    required this.apellido,
    required this.cedula,
    required this.edad,
    required this.ciudad,
  });

  // Convierte el objeto Persona a Map para guardarlo en SQLite
  Map<String, dynamic> toMap() {

    return {
      'id': id,
      'nombre': nombre,
      'apellido': apellido,
      'cedula': cedula,
      'edad': edad,
      'ciudad': ciudad,
    };

  }

}