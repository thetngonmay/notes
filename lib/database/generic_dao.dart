import 'package:sqflite/sqflite.dart';
import '../model/base_model.dart';
import 'db_helper.dart';

typedef FromMap<T> = T Function(Map<String, dynamic> map);

class GenericDao<T extends BaseModel> {
  final String tableName;
  final String uniqueColumn;
  final FromMap<T> fromMap;

  GenericDao({
    required this.tableName,
    required this.uniqueColumn,
    required this.fromMap,
  });

  final dbProvider = DBHelper();
  Future<int> insert(T item) async {
    final db = await dbProvider.database;

    int id = await db.insert(
      tableName,
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    item.id = id;
    return id;
  }

  Future<void> update(T item, dynamic keyValue) async {
    final db = await dbProvider.database;
    await db.update(
      tableName,
      item.toMap(),
      where: '$uniqueColumn = ?',
      whereArgs: [keyValue],
    );
  }

  Future<T?> getById(int id) async {
    final db = await dbProvider.database;
    final result = await db.query(
      tableName,
      where: '$uniqueColumn = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return fromMap(result.first);
    }
    return null;
  }

  Future<List<T>> getAll() async {
    final db = await dbProvider.database;
    final result = await db.query(tableName,);
    return List.generate(result.length, (i) => fromMap(result[i]));
  }

  Future<int> delete(dynamic keyValue) async {
    final db = await dbProvider.database;
    return await db.delete(
      tableName,
      where: '$uniqueColumn = ?',
      whereArgs: [keyValue],
    );
  }

  Future<void> clearAll() async {
    final db = await dbProvider.database;
    await db.delete(tableName);
  }

  Future<bool> exists(dynamic keyValue) async {
    final db = await dbProvider.database;
    final result = await db.query(
      tableName,
      where: '$uniqueColumn = ?',
      whereArgs: [keyValue],
    );
    return result.isNotEmpty;
  }
}
