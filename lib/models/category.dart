import 'json_utils.dart';

class Category {
  const Category({
    required this.id,
    required this.nama,
    this.iconName = 'grid_view',
  });

  final int id;
  final String nama;
  final String iconName;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: Json.asInt(json['id_kategori'] ?? json['id']),
      nama: Json.asString(json['nama']),
      iconName: Json.asString(json['icon_name'], 'grid_view'),
    );
  }
}

class CategoryIconOption {
  const CategoryIconOption({required this.name, required this.label});

  final String name;
  final String label;

  factory CategoryIconOption.fromJson(Map<String, dynamic> json) {
    return CategoryIconOption(
      name: Json.asString(json['icon_name']),
      label: Json.asString(json['label']),
    );
  }
}
