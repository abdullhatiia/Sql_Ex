import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sql_ex/task_model.dart';

class DBHelper {
  static Database? _database;

  static getinstance() async {
    _database ??= await _initDB(dbName: "tasks.db");
    return _database;
  }

  Future insertTask(TaskModel task) async {
    final db = await getinstance();
    return db.insert("tasks", task.toMap());
  }

  Future<List<TaskModel>> getTaskes() async {
    final db = await getinstance();
    final List<Map<String, dynamic>> maps = await db.query("tasks");
    return List.generate(
      maps.length,
      (index) => TaskModel.fromMap(maps[index]),
    );
  }

  Future UpdateTask(TaskModel UpdateTask) async {
    final db = await getinstance();
    return db.update(
      "tasks",
      UpdateTask.toMap(),
      where: "id=?",
      whereArgs: [UpdateTask.id],
    );
  }

  Future deleteTask(int id) async {
    final db = await getinstance();
    return db.delete("tasks", where: "id=?", whereArgs: [id]);
  }
 static Future<Database> _initDB({required String dbName}) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, dbName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => _onDBCreate(db),
    );
  }
 

  static Future<void> _onDBCreate(Database db) async {
    String taskesTableQuery = '''
    CREATE TABLE taskes(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      isCompleted BOOLEAN NOT NULL,
      date TEXT
    )
    ''';
    await db.execute(taskesTableQuery);
  }
}
