
import 'package:emotional_release/db_emotional/emotional_entity.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';


class DBEmotional extends GetxService {
  late Database dbBase;

  Future<DBEmotional> init() async {
    await createEmotionalDB();
    return this;
  }

  createEmotionalDB() async {
    var dbPath = await getDatabasesPath();
    String path = join(dbPath, 'emotional.db');

    dbBase = await openDatabase(path, version: 1,
        onCreate: (Database db, int version) async {
          await createEmotionalTable(db);
        });
  }

  createEmotionalTable(Database db) async {
    await db.execute(
        'CREATE TABLE IF NOT EXISTS emotional (id INTEGER PRIMARY KEY, createdTime TEXT, type INTEGER, content TEXT)');
  }

  insertEmotional(EmotionalEntity entity) async {
    final id = await dbBase.insert('emotional', {
      'createdTime': entity.createdTime.toIso8601String(),
      'type': entity.type,
      'content': entity.content,
    });
    return id;
  }

  cleanEmotionalData() async {
    await dbBase.delete('emotional');
  }

  Future<List<EmotionalEntity>> getEmotionalAllData() async {
    var result = await dbBase.query('emotional', orderBy: 'createdTime DESC');
    return result.map((e) => EmotionalEntity.fromJson(e)).toList();
  }
}
