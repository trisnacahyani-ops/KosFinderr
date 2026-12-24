class Kos {
  final String id;
  final String ownerId;
  final String name;
  final String area;
  final String address;
  final int price;
  final List<String> facilities;
  final int availableRooms;
  final String? description;
  final String? contactPhone;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Kos({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.area,
    required this.address,
    required this.price,
    required this.facilities,
    required this.availableRooms,
    this.description,
    this.contactPhone,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Kos.fromJson(Map<String, dynamic> json) {
    return Kos(
      id: (json['id'] ?? '').toString(),
      ownerId: (json['owner_id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      area: (json['area'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      price: _parseInt(json['price']),
      facilities: _parseStringList(json['facilities']),
      availableRooms: _parseInt(json['available_rooms']),
      description: json['description'] as String?,
      contactPhone: json['contact_phone'] as String?,
      createdAt: _parseDateTime(json['created_at']),
      updatedAt: _parseDateTime(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'owner_id': ownerId,
      'name': name,
      'area': area,
      'address': address,
      'price': price,
      'facilities': facilities,
      'available_rooms': availableRooms,
      'description': description,
      'contact_phone': contactPhone,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static List<String> _parseStringList(dynamic value) {
    if (value is List) {
      return value.map((item) => item.toString()).toList();
    }
    return const [];
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }
}
