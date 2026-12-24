import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder/models/kos.dart';
import 'package:kosfinder/providers/kos_provider.dart';
import 'package:kosfinder/repositories/kos_repository.dart';

class _FakeKosRepository extends KosRepository {
  final List<Kos> items;
  _FakeKosRepository(this.items);

  @override
  Future<List<Kos>> getKosList() async => items;

  @override
  Future<Kos?> getKosById(String id) async {
    for (final k in items) {
      if (k.id == id) return k;
    }
    return null;
  }
}

Kos _sampleKos(String id, String name, String area, int price) {
  final now = DateTime(2026, 12, 24);
  return Kos(
    id: id,
    ownerId: 'owner-1',
    name: name,
    area: area,
    address: 'Jl. Contoh',
    price: price,
    facilities: const ['WiFi'],
    availableRooms: 2,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('KosProvider T07 - Pencarian Area Case-Insensitive', () {
    late KosProvider provider;

    setUp(() async {
      provider = KosProvider(
        _FakeKosRepository([
          _sampleKos('1', 'Kos Harmoni', 'Singaraja', 750000),
          _sampleKos('2', 'Kos Cempaka', 'Denpasar', 1350000),
          _sampleKos('3', 'Kos Damai', 'Ubud', 1200000),
        ]),
      );
      await provider.fetchKosList();
    });

    test('pencarian area tidak membedakan huruf besar dan kecil', () {
      provider.setSearchQuery('singaraja');
      expect(provider.kosList.length, 1);
      expect(provider.kosList.first.area, 'Singaraja');

      provider.setSearchQuery('DENPASAR');
      expect(provider.kosList.length, 1);
      expect(provider.kosList.first.area, 'Denpasar');

      provider.setSearchQuery('UbUd');
      expect(provider.kosList.length, 1);
      expect(provider.kosList.first.area, 'Ubud');
    });

    test('pencarian kosong mengembalikan semua data dan tidak cocok mengembalikan kosong', () {
      provider.setSearchQuery('');
      expect(provider.kosList.length, 3);

      provider.setSearchQuery('Gianyar');
      expect(provider.kosList, isEmpty);
      expect(provider.isEmpty, isTrue);
    });

    test('filter harga maksimal membatasi hasil sesuai harga <= maxPrice', () {
      provider.setMaxPrice(1200000);
      expect(provider.kosList.length, 2);
      expect(provider.kosList.every((k) => k.price <= 1200000), isTrue);

      provider.setMaxPrice(null);
      expect(provider.kosList.length, 3);
    });
  });
}
