import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// LOGIC: the database that needs to be first be initialised before operations
late Database database;

// LOGIC: open goals.db, and create the goals table the first time
Future<void> initDatabase() async {
  String folder = await getDatabasesPath();
  String filePath = join(folder, 'goals.db');

  database = await openDatabase(
    filePath,
    version: 1,
    onCreate: (db, version) async {
      await db.execute(
        'CREATE TABLE goals (id INTEGER PRIMARY KEY AUTOINCREMENT, subject TEXT, hours INTEGER, done INTEGER)',
      );
    },
  );
}
