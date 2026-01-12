import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/jadwal_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'jadwal_piket.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE jadwal(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        namaPetugas TEXT,
        hari TEXT,
        tanggal TEXT,
        keterangan TEXT
      )
    ''');
  }

  Future<int> insertJadwal(Jadwal jadwal) async {
    Database db = await database;
    return await db.insert('jadwal', jadwal.toMap());
  }

  Future<List<Jadwal>> getJadwalList() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('jadwal', orderBy: 'id DESC');
    return List.generate(maps.length, (i) {
      return Jadwal.fromMap(maps[i]);
    });
  }

  Future<int> updateJadwal(Jadwal jadwal) async {
    Database db = await database;
    return await db.update(
      'jadwal',
      jadwal.toMap(),
      where: 'id = ?',
      whereArgs: [jadwal.id],
    );
  }

  Future<int> deleteJadwal(int id) async {
    Database db = await database;
    return await db.delete(
      'jadwal',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
