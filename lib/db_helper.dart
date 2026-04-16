import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), 'passwords.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE passwords(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            site TEXT,
            username TEXT,
            password TEXT
          )
        ''');
      },
    );
  }

  insert(Map<String, dynamic> data) async {
    final dbClient = await db;
    return dbClient.insert('passwords', data);
  }

  getData() async {
    final dbClient = await db;
    return dbClient.query('passwords');
  }

  delete(int id) async {
    final dbClient = await db;
    return dbClient.delete(
      'passwords',
      where: 'id=?',
      whereArgs: [id],
    );
  }

  update(Map<String, dynamic> data, int id) async {
    final dbClient = await db;
    return dbClient.update(
      'passwords',
      data,
      where: 'id=?',
      whereArgs: [id],
    );
  }
}