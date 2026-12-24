import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder/models/kos.dart';

void main() {
  group('Kos model', () {
    test('fromJson parses complete JSON with num/double/String price safely', () {
      final json = <String, dynamic>{
        'id': 'kos-1',
        'owner_id': 'owner-1',
        'name': 'Kos Melati',
        'area': 'Pogung',
        'address': 'Jl. Kaliurang KM 5',
        'price': 1250000.0,
        'facilities': ['WiFi', 'AC', 'Kamar Mandi Dalam'],
        'available_rooms': '3',
        'description': 'Dekat kampus',
        'contact_phone': '08123456789',
        'created_at': '2026-12-24T10:00:00.000Z',
        'updated_at': '2026-12-24T10:00:00.000Z',
      };

      final kos = Kos.fromJson(json);

      expect(kos.id, 'kos-1');
      expect(kos.ownerId, 'owner-1');
      expect(kos.name, 'Kos Melati');
      expect(kos.area, 'Pogung');
      expect(kos.address, 'Jl. Kaliurang KM 5');
      expect(kos.price, 1250000);
      expect(kos.facilities, ['WiFi', 'AC', 'Kamar Mandi Dalam']);
      expect(kos.availableRooms, 3);
      expect(kos.description, 'Dekat kampus');
      expect(kos.contactPhone, '08123456789');

      final serialized = kos.toJson();
      expect(serialized['price'], 1250000);
      expect(serialized['owner_id'], 'owner-1');
    });

    test('fromJson handles nullable fields safely', () {
      final json = <String, dynamic>{
        'id': 'kos-2',
        'owner_id': 'owner-2',
        'name': 'Kos Mawar',
        'area': 'Gejayan',
        'address': 'Jl. Affandi',
        'price': 800000,
        'facilities': <String>[],
        'available_rooms': 0,
        'description': null,
        'contact_phone': null,
        'created_at': '2026-12-24T10:00:00.000Z',
        'updated_at': '2026-12-24T10:00:00.000Z',
      };

      final kos = Kos.fromJson(json);

      expect(kos.description, isNull);
      expect(kos.contactPhone, isNull);
      expect(kos.facilities, isEmpty);
      expect(kos.availableRooms, 0);
    });
  });
}
