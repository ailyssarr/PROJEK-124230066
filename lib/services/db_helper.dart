import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/record_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('poopyta.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE records ADD COLUMN lat REAL;');
          await db.execute('ALTER TABLE records ADD COLUMN long REAL;');
        }
      },
    );
  }

 Future _createDB(Database db, int version) async {
  await db.execute('''
    CREATE TABLE records (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT,
      description TEXT,
      dateTime TEXT,
      latitude REAL,
      longitude REAL
    )
  ''');
}

  Future<void> deleteDatabaseFile() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'poopyta.db');
    await deleteDatabase(path);
    print("🧹 Database lama sudah dihapus!");
  }

  Future<int> insertRecord(RecordModel record) async {
    final db = await instance.database;
    return await db.insert('records', record.toMap());
  }

 
  Future<List<RecordModel>> getRecords() async {
    final db = await instance.database;
    final result = await db.query('records', orderBy: 'id DESC');
    return result.map((json) => RecordModel.fromMap(json)).toList();
  }

  
  Future<void> clearRecords() async {
    final db = await instance.database;
    await db.delete('records');
  }
}
