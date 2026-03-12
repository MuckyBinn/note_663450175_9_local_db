import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await _initDB('notes.db');

    return _database!;
  }

  Future<Database> _initDB(String filePath) async {

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {

    await db.execute('''
CREATE TABLE notes(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  tags TEXT,
  createdAt TEXT NOT NULL,
  deadline TEXT
)
''');
  }

  Future<Note> create(Note note) async {

    final db = await instance.database;

    final id = await db.insert('notes', note.toJson());

    return note.copy(id: id);
  }

  Future<List<Note>> readAllNotes() async {

    final db = await instance.database;

    final result = await db.query(
      'notes',
      orderBy: 'createdAt DESC',
    );

    return result.map((json) => Note.fromJson(json)).toList();
  }

  Future<int> update(Note note) async {

    final db = await instance.database;

    return db.update(
      'notes',
      note.toJson(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> delete(int id) async {

    final db = await instance.database;

    return db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

}