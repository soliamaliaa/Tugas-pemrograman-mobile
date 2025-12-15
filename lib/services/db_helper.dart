import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/movie.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'cinemate.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) {
      return db.execute(
        "CREATE TABLE watchlist(id INTEGER PRIMARY KEY, title TEXT, overview TEXT, posterPath TEXT)",
      );
    });
  }

  // Create
  Future<void> insertMovie(Movie movie) async {
    final db = await database;
    await db.insert('watchlist', movie.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // Read
  Future<List<Movie>> getWatchlist() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('watchlist');
    return List.generate(maps.length, (i) {
      return Movie(
        id: maps[i]['id'],
        title: maps[i]['title'],
        overview: maps[i]['overview'],
        posterPath: maps[i]['posterPath'],
      );
    });
  }

  // Delete
  Future<void> deleteMovie(int id) async {
    final db = await database;
    await db.delete('watchlist', where: 'id = ?', whereArgs: [id]);
  }
}