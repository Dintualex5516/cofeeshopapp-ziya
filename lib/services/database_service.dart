import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/coffee_shop_model.dart';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'favorites.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorites(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            lat REAL,
            lng REAL,
            address TEXT,
            imageUrl TEXT,
            rating REAL,
            openingHours TEXT,
            description TEXT
          )
        ''');
      },
    );
  }

  Future<int> addFavorite(CoffeeShop shop) async {
    final db = await database;
    return await db.insert(
      'favorites',
      shop.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CoffeeShop>> getFavorites() async {
    final db = await database;
    final maps = await db.query('favorites');
    return maps.map((m) => CoffeeShop.fromMap(m)).toList();
  }

  Future<int> removeFavorite(int id) async {
    final db = await database;
    return await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isFavorite(int? id, {String? name}) async {
    final db = await database;
    if (id != null) {
      final maps = await db.query('favorites', where: 'id = ?', whereArgs: [id]);
      return maps.isNotEmpty;
    } else if (name != null) {
      final maps = await db.query('favorites', where: 'name = ?', whereArgs: [name]);
      return maps.isNotEmpty;
    }
    return false;
  }
}
