
import 'package:injectable/injectable.dart';

import '../models/cinema.dart';
import 'cinema_database.dart' as db;

@lazySingleton
class CinemaRepository {
  final db.AppDatabase _database;

  CinemaRepository(this._database);

  Future<List<Cinema>> fetchCinemas() async {
    final List<db.CinemaRow> rows =
    await _database.select(_database.cinemas).get();

    return rows
        .map(
          (row) => Cinema(
        name: row.name,
        description: row.description,
        image: row.image,
      ),
    )
        .toList();
  }
}