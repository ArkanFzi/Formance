import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

// Watch all laptops as stream
final laptopListProvider = StreamProvider<List<Laptop>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchAllLaptops();
});

// Search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Filtered laptop list
final filteredLaptopProvider = StreamProvider<List<Laptop>>((ref) {
  final db = ref.watch(databaseProvider);
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return db.watchAllLaptops();
  return db.watchLaptopsByQuery(query);
});

// Kondisi filter
final kondisiFilterProvider = StateProvider<String?>((ref) => null);

class InventoryNotifier extends StateNotifier<AsyncValue<void>> {
  InventoryNotifier(this._db) : super(const AsyncValue.data(null));

  final AppDatabase _db;

  Future<void> addLaptop({
    required String nama,
    required String merk,
    required String spesifikasi,
    required String kondisi,
    required String lokasi,
    required DateTime tanggalBeli,
    String? catatan,
  }) async {
    state = const AsyncValue.loading();
    try {
      await _db.insertLaptop(
        LaptopsCompanion(
          nama: drift.Value(nama),
          merk: drift.Value(merk),
          spesifikasi: drift.Value(spesifikasi),
          kondisi: drift.Value(kondisi),
          lokasi: drift.Value(lokasi),
          tanggalBeli: drift.Value(tanggalBeli),
          catatan: drift.Value(catatan),
        ),
      );
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateLaptop(Laptop laptop) async {
    state = const AsyncValue.loading();
    try {
      await _db.updateLaptop(laptop);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteLaptop(int id) async {
    await _db.deleteLaptop(id);
  }
}

final inventoryNotifierProvider =
    StateNotifierProvider<InventoryNotifier, AsyncValue<void>>((ref) {
      final db = ref.watch(databaseProvider);
      return InventoryNotifier(db);
    });
