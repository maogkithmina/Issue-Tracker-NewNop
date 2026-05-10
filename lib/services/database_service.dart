import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/issue.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('issues.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE issues(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        status TEXT NOT NULL,
        priority TEXT NOT NULL,
        assignee TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT
      )
    ''');
  }

  Future<Issue> createIssue(Issue issue) async {
    final db = await database;
    final id = await db.insert('issues', issue.toMap());
    return issue.copyWith(id: id);
  }

  Future<Issue> updateIssue(Issue issue) async {
    final db = await database;
    await db.update(
      'issues',
      issue.toMap(),
      where: 'id = ?',
      whereArgs: [issue.id],
    );
    return issue;
  }

  Future<void> deleteIssue(int id) async {
    final db = await database;
    await db.delete('issues', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Issue>> getAllIssues() async {
    final db = await database;
    final result = await db.query('issues', orderBy: 'created_at DESC');
    return result.map((json) => Issue.fromMap(json)).toList();
  }

  Future<Issue?> getIssue(int id) async {
    final db = await database;
    final result = await db.query('issues', where: 'id = ?', whereArgs: [id]);
    return result.isNotEmpty ? Issue.fromMap(result.first) : null;
  }

  Future<void> clearAllIssues() async {
    final db = await database;
    await db.delete('issues');
  }
}
