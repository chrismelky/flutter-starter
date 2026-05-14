import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:retail_pos/features/auth/domain/user_entity.dart';

part 'app_database.g.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().unique()();
  TextColumn get role =>
      text().withDefault(const Constant('admin'))();
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Users])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'retail_pos_db');
  }

  Future<UserEntity?> getUserById(String id) async {
    final query = select(users)..where((u) => u.id.equals(id));
    final row = await query.getSingleOrNull();
    return row == null ? null : _toEntity(row);
  }

  Future<void> upsertUser(UserEntity user) async {
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: user.id,
        name: user.name,
        phone: user.phone,
        role: Value(user.role),
        biometricEnabled: Value(user.biometricEnabled),
        createdAt: Value(user.createdAt),
      ),
    );
  }

  UserEntity _toEntity(User row) {
    return UserEntity(
      id: row.id,
      name: row.name,
      phone: row.phone,
      role: row.role,
      biometricEnabled: row.biometricEnabled,
      createdAt: row.createdAt,
    );
  }
}
