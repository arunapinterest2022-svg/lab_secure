import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'dart:convert';
import 'package:crypto/crypto.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    final dbPath = p.join(
      await getDatabasesPath(),
      'labsecure.db',
    );

    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');
      },
    );

    return _db!;
  }

  static String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  // Тіркелу
  static Future<bool> register(
      String name,
      String email,
      String password,
      ) async {
    try {
      final db = await database;

      await db.insert('users', {
        'name': name.trim(),
        'email': email.toLowerCase().trim(),
        'password': hashPassword(password),
      });

      return true;
    } catch (e) {
      return false;
    }
  }

  // Жүйеге кіру
  static Future<Map<String, dynamic>?> login(
      String email,
      String password,
      ) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [
        email.toLowerCase().trim(),
        hashPassword(password),
      ],
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first;
  }
}