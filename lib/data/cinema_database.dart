
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:injectable/injectable.dart';

part 'cinema_database.g.dart';

@DataClassName('CinemaRow')
class Cinemas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get image => text()();
}

@lazySingleton
@DriftDatabase(tables: [Cinemas])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      await batch((batch) {
        batch.insertAll(cinemas, [
          CinemasCompanion.insert(
            name: 'Netflix',
            description: 'Фильмы и сериалы со всего мира',
            image: 'assets/cinema1.jpg',
          ),
          CinemasCompanion.insert(
            name: 'Кинопоиск',
            description: 'Фильмы, сериалы и мультфильмы',
            image: 'assets/cinema2.jpg',
          ),
          CinemasCompanion.insert(
            name: 'IVI',
            description: 'Просмотр фильмов и сериалов онлайн',
            image: 'assets/cinema3.jpg',
          ),
          CinemasCompanion.insert(
            name: 'Okko',
            description: 'Фильмы, сериалы и спортивные трансляции',
            image: 'assets/cinema4.jpg',
          ),
          CinemasCompanion.insert(
            name: 'KION',
            description: 'Фильмы, сериалы и оригинальные проекты',
            image: 'assets/cinema5.jpg',
          ),
        ]);
      });
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    return driftDatabase(
      name: 'cinemas_drift.db',
      native: DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  });
}