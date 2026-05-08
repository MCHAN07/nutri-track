import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/food_entry.dart';
import '../models/user_profile.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static const _dbName = 'nutritrack.db';
  static const _dbVersion = 1;

  static const profileTable = 'user_profile';
  static const entryTable = 'food_entries';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _init();
    return _database!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $profileTable (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            age INTEGER NOT NULL,
            height_cm REAL NOT NULL,
            weight_kg REAL NOT NULL,
            gender TEXT NOT NULL,
            activity_level TEXT NOT NULL,
            goal TEXT NOT NULL,
            target_calories INTEGER NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE $entryTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            source TEXT NOT NULL,
            title TEXT NOT NULL,
            note TEXT NOT NULL,
            total_calories INTEGER NOT NULL,
            created_at TEXT NOT NULL,
            items_json TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {},
    );
  }

  Future<UserProfile?> getProfile() async {
    final db = await database;
    final rows = await db.query(profileTable, limit: 1);
    if (rows.isEmpty) return null;
    return UserProfile.fromMap(rows.first);
  }

  Future<int> saveProfile(UserProfile profile) async {
    final db = await database;
    return db.insert(
      profileTable,
      profile.copyWith(id: 1).toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> deleteProfile() async {
    final db = await database;
    return db.delete(profileTable);
  }

  Future<int> addEntry(FoodEntry entry) async {
    final db = await database;
    return db.insert(entryTable, entry.toMap());
  }

  Future<List<FoodEntry>> getAllEntries() async {
    final db = await database;
    final rows = await db.query(entryTable, orderBy: 'created_at DESC');
    return rows.map((e) => FoodEntry.fromMap(e)).toList();
  }

  Future<List<FoodEntry>> getEntriesForDate(DateTime date) async {
    final db = await database;
    final key = date.toIso8601String().substring(0, 10);
    final rows = await db.query(
      entryTable,
      where: 'substr(created_at, 1, 10) = ?',
      whereArgs: [key],
      orderBy: 'created_at DESC',
    );
    return rows.map((e) => FoodEntry.fromMap(e)).toList();
  }

  Future<int> getCaloriesForDate(DateTime date) async {
    final entries = await getEntriesForDate(date);
    return entries.fold<int>(0, (sum, item) => sum + item.totalCalories);
  }

  Future<int> deleteEntry(int id) async {
    final db = await database;
    return db.delete(entryTable, where: 'id = ?', whereArgs: [id]);
  }
}
