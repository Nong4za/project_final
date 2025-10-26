import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/tale.dart';

class DatabaseHelper {
  static const _databaseName = 'fairy_tale.db';
  static const _databaseVersion = 1;

  static const tableTales = 'tales';
  static const columnId = 'id';
  static const columnTitle = 'title';
  static const columnStory = 'story';
  static const columnAut = 'aut';
  static const columnMainch = 'mainch';
  static const columnGenre = 'genre';

  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableTales(
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnTitle TEXT NOT NULL,
        $columnStory TEXT NOT NULL,
        $columnAut TEXT NOT NULL,
        $columnMainch TEXT NOT NULL,
        $columnGenre TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertTale(Tale tale) async {
    final db = await database;
    return await db.insert(tableTales, tale.toMap());
  }

  Future<List<Tale>> getAllTales() async {
    final db = await database;
    final maps = await db.query(tableTales, orderBy: '$columnId DESC');
    return List.generate(maps.length, (i) => Tale.fromMap(maps[i]));
  }

  Future<int> updateTale(Tale tale) async {
    final db = await database;
    return await db.update(
      tableTales,
      tale.toMap(),
      where: '$columnId = ?',
      whereArgs: [tale.id],
    );
  }

  Future<int> deleteTale(int id) async {
    final db = await database;
    return await db.delete(
      tableTales,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }
}
