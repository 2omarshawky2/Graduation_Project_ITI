import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqfliteHelper {
  static Database? _db;

  Future<Database?> get db async {
    if (_db == null) {
      _db = await initialDb();
      return _db;
    } else {
      return _db;
    }
  }

  initialDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'storehub.db');
    Database mydb = await openDatabase(path,
        onCreate: _onCreate, version: 1, onUpgrade: _onUpgrade);
    return mydb;
  }

  _onUpgrade(Database db, int oldVersion, int newVersion) {
  }

  _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE "cart" (
        "id" INTEGER NOT NULL PRIMARY KEY,
        "title" TEXT NOT NULL,
        "price" REAL NOT NULL,
        "image" TEXT NOT NULL,
        "quantity" INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE "wishlist" (
        "id" INTEGER NOT NULL PRIMARY KEY,
        "title" TEXT NOT NULL,
        "price" REAL NOT NULL,
        "image" TEXT NOT NULL
      )
    ''');
    print("Database and Cart Table Created ========================");
  }
}