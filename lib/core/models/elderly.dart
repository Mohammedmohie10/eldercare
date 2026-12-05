import 'package:eldersafe_app/core/utils/parse_utils.dart';

// المسن: من GET /api/elderly
class Elderly {
  final String id;
  final String name;
  final int? age;
  final String? address;

  const Elderly({
    required this.id,
    required this.name,
    this.age,
    this.address,
  });

  static Elderly? tryParse(dynamic data) {
    if (data is! Map) return null;

    final id = parseString(data['_id']);
    if (id == null) return null;

    final age = data['age'];
    return Elderly(
      id: id,
      name: parseString(data['name']) ?? 'بدون اسم',
      age: age is num ? age.toInt() : null,
      address: parseString(data['address']),
    );
  }
}