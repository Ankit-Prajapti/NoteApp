import "package:sqflite/sqflite.dart" as sqflite;
import "package:path/path.dart";

class NotesDatabase {
  static final NotesDatabase instance = NotesDatabase._init();
  NotesDatabase._init();

  static sqflite.Database? _database;

  Future<sqflite.Database> get database async {
    if (_database != null) return _database!;

    _database = await _intiDB("notes.db");
    return _database!;
  }

  Future<sqflite.Database> _intiDB(String filePath) async {
    final dbPath = await sqflite.getDatabasesPath();
    final path = join(dbPath, filePath);

    return await sqflite.openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(sqflite.Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT NOT NULL,
      date TEXT NOT NULL,
      color INTEGER NOT NULL DEFAULT 0
      )
''');
  }

  // Adding notes
  Future<int> addNote(
    String title,
    String description,
    String date,
    int color,
  ) async {
    final db = await instance.database;
    return await db.insert('notes', {
      'title': title,
      'description': description,
      'date': date,
      'color': color,
    });
  }

  // getNotes
  Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await instance.database;
    return await db.query('notes', orderBy: 'date DESC');
  }

  // updateNotes
  Future<int> updateNote(
    int id,
    String title,
    String description,
    String date,
    int color,
  ) async {
    final db = await instance.database;
    return await db.update(
      'notes',
      {
        "title": title,
        "description": description,
        "date": date,
        "color": color,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // deleteNote
  Future<int> deleteNote(int id) async{
    final db = await instance.database;
    return await db.delete('notes', where: "id = ?", whereArgs: [id]);
  }
}
