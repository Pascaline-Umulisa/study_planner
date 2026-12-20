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

// LOGIC: save a goal and give back its new id
Future<int> insertGoal(Map goal) async {
  int done = 0;
  if (goal['done'] == true) {
    done = 1;
  }

  int id = await database.insert('goals', {
    'subject': goal['subject'],
    'hours': goal['hours'],
    'done': done,
  });
  return id;
}

// LOGIC: raed all saved goals
Future<List<Map>> getGoals() async {
  List<Map> rows = await database.query('goals');
  List<Map> goals = [];

  for (int i = 0; i < rows.length; i++) {
    goals.add({
      'id': rows[i]['id'],
      'subject': rows[i]['subject'],
      'hours': rows[i]['hours'],
      'done': rows[i]['done'] == 1,
    });
  }

  return goals;
}

// LOGIC: change if a goal is done or not done in the database
Future<void> updateGoal(int id, bool done) async {
  int doneNumber = 0;
  if (done == true) {
    doneNumber = 1;
  }

  await database.update(
    'goals',
    {'done': doneNumber},
    where: 'id = ?',
    whereArgs: [id],
  );
}

// LOGIC: remove one goal from the database
Future<void> deleteGoal(int id) async {
  await database.delete(
    'goals',
    where: 'id = ?',
    whereArgs: [id],
  );
}