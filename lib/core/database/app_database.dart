import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

// define the table
class Laptops extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nama => text().withLength(min: 1, max: 100)();
  TextColumn get merk => text().withLength(min: 1, max: 50)();
  TextColumn get spesifikasi => text()();
  TextColumn get kondisi => text().withDefault(const Constant('Baik'))();
  TextColumn get lokasi => text()();
  DateTimeColumn get tanggalBeli => dateTime()();
  TextColumn get catatan => text().nullable()();
}

@DriftDatabase(tables: [Laptops])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Queries
  Future<List<Laptop>> getAllLaptops() => select(laptops).get();

  Stream<List<Laptop>> watchAllLaptops() => select(laptops).watch();

  Stream<List<Laptop>> watchLaptopsByQuery(String query) {
    return (select(laptops)..where(
      (t) =>
          t.nama.like('%$query%') |
          t.merk.like('%$query%') |
          t.lokasi.like('%$query%'),
    )).watch();
  }

  Future<int> insertLaptop(LaptopsCompanion laptop) =>
      into(laptops).insert(laptop);

  Future<bool> updateLaptop(Laptop laptop) => update(laptops).replace(laptop);

  Future<int> deleteLaptop(int id) =>
      (delete(laptops)..where((t) => t.id.equals(id))).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'laptops.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
