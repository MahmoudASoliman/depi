import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'package:depi/Fetures/auth/data/models/user_model.dart';

class LocalUserDb {
  LocalUserDb._();
  static final LocalUserDb instance = LocalUserDb._();

  Database? _db;
  Future<Database> get _database async {
    if (_db != null) return _db!;
    final base = await getDatabasesPath();
    final path = p.join(base, 'depi_auth.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password TEXT NOT NULL
          );
        ''');
      },
    );
    return _db!;
  }

  Future<int> registerUser(UserModel user) async {
    final db = await _database;
    return db.insert(
      'users',
      user.toMap()..remove('id'),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<UserModel?> getUserByCreds(String username, String password) async {
    final db = await _database;
    final rows = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserModel.fromMap(rows.first);
  }
}
