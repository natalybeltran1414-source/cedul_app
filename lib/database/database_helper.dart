// Librería para usar SQLite en Flutter
import 'package:sqflite/sqflite.dart';

// Librería para manejar rutas de archivos
import 'package:path/path.dart';

// Modelo de datos Persona
import '../models/persona_model.dart';

// Clase que gestiona la base de datos
class DatabaseHelper {

  // Instancia única de la base de datos (Singleton)
  static final DatabaseHelper instance = DatabaseHelper._init();

  // Variable que guarda la base de datos
  static Database? _database;

  // Constructor privado
  DatabaseHelper._init();

  // Obtiene la base de datos
  Future<Database> get database async {

    // Si ya existe la devuelve
    if (_database != null) return _database!;

    // Si no existe la crea
    _database = await _initDB('personas.db');

    return _database!;

  }

  // Inicializa la base de datos
  Future<Database> _initDB(String filePath) async {

    // Ruta donde se guardan las bases de datos
    final dbPath = await getDatabasesPath();

    // Une la ruta con el nombre del archivo
    final path = join(dbPath, filePath);

    // Abre o crea la base de datos
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );

  }

  // Crea la tabla personas
  Future _createDB(Database db, int version) async {

    await db.execute('''
      CREATE TABLE personas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        apellido TEXT,
        cedula TEXT,
        edad INTEGER,
        ciudad TEXT
      )
    ''');

  }

  // Inserta una persona en la base de datos
  Future insertPersona(Persona persona) async {

    final db = await instance.database;

    return await db.insert('personas', persona.toMap());

  }

  // Obtiene todas las personas
  Future<List<Map<String, dynamic>>> getPersonas() async {

    final db = await instance.database;

    return await db.query('personas');

  }

  // Elimina una persona por id
  Future deletePersona(int id) async {

    final db = await instance.database;

    return await db.delete(
      'personas',
      where: 'id = ?',
      whereArgs: [id],
    );

  }

}