import 'json_utils.dart';

class Category {
  const Category({
    required this.id,
    required this.nama,
    this.iconName = 'inventory',
  });

  final int id;
  final String nama;
  final String iconName;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: Json.asInt(json['id_kategori'] ?? json['id']),
      nama: Json.asString(json['nama']),
      iconName: Json.asString(json['icon_name'], 'inventory'),
    );
  }
}
