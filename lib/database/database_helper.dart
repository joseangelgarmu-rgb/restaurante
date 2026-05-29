import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/comida.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();

  factory DatabaseHelper() => instance;

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB();

    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'foodiebook.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE comidas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        categoria TEXT,
        descripcion TEXT,
        calificacion INTEGER,
        foto TEXT
      )
    ''');
  }

  Future<int> insertarComida(Comida comida) async {
    final db = await database;

    return await db.insert(
      'comidas',
      comida.toMap(),
    );
  }

  Future<List<Comida>> obtenerComidas() async {
    final db = await database;

    final maps = await db.query('comidas');

    return maps.map((e) => Comida.fromMap(e)).toList();
  }

  Future<int> actualizarComida(Comida comida) async {
    final db = await database;

    return await db.update(
      'comidas',
      comida.toMap(),
      where: 'id = ?',
      whereArgs: [comida.id],
    );
  }

  Future<int> eliminarComida(int id) async {
    final db = await database;

    return await db.delete(
      'comidas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}