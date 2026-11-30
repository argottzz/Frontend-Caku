import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/category.dart';

class CategoryStrip extends StatelessWidget {
  const CategoryStrip({
    super.key,
    required this.categories,
    required this.onSelect,
    this.selectedId,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
  });

  final List<Category> categories;

  final int? selectedId;
  final ValueChanged<int?> onSelect;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      CategoryTile(
        label: 'Semua',
        icon: Icons.grid_view_rounded,
        selected: selectedId == null,
        onTap: () => onSelect(null),
      ),
      for (final category in categories)
        CategoryTile(
          label: category.iconData.label,
          icon: category.iconData.icon,
          selected: selectedId == category.id,
          onTap: () => onSelect(category.id),
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Tampilkan 5,5 item per layar agar item ke-6 mengintip sebagai
        // isyarat bahwa daftar bisa digeser.
        final tileWidth = constraints.maxWidth / 5.5;
        // Tinggi dipatok ke isi ubin: chip 44 + jarak 8 + label dua baris 11px.
        // Sebelumnya 104px, menyisakan ruang kosong di atas strip sehingga tepi
        // atasnya tidak sejajar dengan kolom pencarian di atasnya.
        const stripHeight = 44.0 + AppSpacing.sm + 28.0;

        return SizedBox(
          height: stripHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            // Padding dipakai apa adanya di kedua ujung. Menambah ruang ekstra
            // di kanan membuat ubin terakhir berhenti jauh dari tepi, sehingga
            // jarak kanan tidak lagi sama dengan jarak kiri saat digeser habis.
            padding: padding,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) =>
                SizedBox(width: tileWidth, child: items[index]),
          ),
        );
      },
    );
  }
}

IconData categoryIconFor(String nama) {
  final n = nama.toLowerCase();
  if (n.contains('tenda')) return Icons.change_history_rounded;
  if (n.contains('tas') || n.contains('carrier')) {
    return Icons.backpack_outlined;
  }
  if (n.contains('kompor')) return Icons.local_fire_department_outlined;
  if (n.contains('lampu') || n.contains('senter')) {
    return Icons.lightbulb_outline_rounded;
  }
  if (n.contains('listrik') || n.contains('daya')) {
    return Icons.bolt_outlined;
  }
  if (n.contains('matras')) return Icons.bed_outlined;
  if (n.contains('tidur') || n.contains('sleeping')) {
    return Icons.airline_seat_flat_outlined;
  }
  if (n.contains('masak') || n.contains('cookware')) {
    return Icons.restaurant_outlined;
  }
  if (n.contains('kursi')) return Icons.chair_outlined;
  if (n.contains('meja')) return Icons.table_restaurant_outlined;
  if (n.contains('jaket') || n.contains('pakaian')) {
    return Icons.checkroom_outlined;
  }
  if (n.contains('sepatu')) return Icons.directions_walk_rounded;
  if (n.contains('air') || n.contains('botol')) {
    return Icons.water_drop_outlined;
  }
  return Icons.inventory_2_outlined;
}

String categoryShortLabel(String nama) {
  final n = nama.toLowerCase();
  if (n.contains('tenda')) return 'Tenda';
  if (n.contains('tidur') || n.contains('sleeping') || n.contains('matras')) {
    return 'Tidur';
  }
  if (n.contains('masak') || n.contains('cookware')) return 'Masak';
  if (n.contains('listrik') || n.contains('lampu') || n.contains('senter')) {
    return 'Listrik';
  }
  if (n.contains('pakaian') || n.contains('jaket')) return 'Pakaian';
  if (n.contains('tas') || n.contains('carrier')) return 'Carrier';
  if (n.contains('sepatu')) return 'Sepatu';
  if (n.contains('air') || n.contains('botol')) return 'Air';
  final parts = nama.trim().split(RegExp(r'\s+'));
  return parts.isEmpty ? nama : parts.first;
}

IconData iconDataForName(String? name) {
  switch (name) {
    case 'tent':
      return Icons.change_history_rounded;
    case 'bed':
      return Icons.bed_outlined;
    case 'cook':
      return Icons.restaurant_outlined;
    case 'utensils':
      return Icons.restaurant_menu_rounded;
    case 'fire':
      return Icons.bolt_rounded;
    case 'flashlight':
      return Icons.flashlight_on_rounded;
    case 'backpack':
      return Icons.backpack_outlined;
    case 'clothes':
      return Icons.checkroom_outlined;
    case 'water':
      return Icons.water_drop_outlined;
    case 'hiking':
      return Icons.terrain_rounded;
    case 'box':
      return Icons.inventory_2_outlined;
    case 'medical_services':
      return Icons.medical_services_outlined;
    case 'grid_view':
      return Icons.grid_view_rounded;
    default:
      return Icons.grid_view_rounded;
  }
}
const List<({String name, IconData icon, String label})>
availableCategoryIcons = <({String name, IconData icon, String label})>[
  (name: 'tent', icon: Icons.change_history_rounded, label: 'Tenda'),
  (name: 'bed', icon: Icons.bed_outlined, label: 'Perlengkapan Tidur'),
  (name: 'cook', icon: Icons.restaurant_outlined, label: 'Peralatan Masak'),
  (name: 'utensils', icon: Icons.restaurant_menu_rounded, label: 'Peralatan Makan'),
  (name: 'fire', icon: Icons.bolt_rounded, label: 'Api dan Penerangan'),
  (name: 'flashlight', icon: Icons.flashlight_on_rounded, label: 'Senter'),
  (name: 'backpack', icon: Icons.backpack_outlined, label: 'Ransel dan Tas'),
  (name: 'clothes', icon: Icons.checkroom_outlined, label: 'Pakaian'),
  (name: 'water', icon: Icons.water_drop_outlined, label: 'Air dan Kebersihan'),
  (name: 'hiking', icon: Icons.terrain_rounded, label: 'Perlengkapan Mendaki'),
  (name: 'box', icon: Icons.inventory_2_outlined, label: 'Wadah dan Kotak'),
  (name: 'medical_services', icon: Icons.medical_services_outlined, label: 'Peralatan P3K'),
  (name: 'grid_view', icon: Icons.grid_view_rounded, label: 'Umum'),
];

class CategoryIconData {
  const CategoryIconData({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

extension CategoryIconDataX on Category {
  /// Ikon dan sebutan pendek untuk chip filter.
  ///
  /// Ikon yang tersimpan dari admin hanya dipakai bila nama kategori tidak
  /// cocok dengan kata kunci mana pun. Contoh nyata: "Perlengkapan Listrik"
  /// tersimpan dengan `icon_name = fire` sehingga tampil sebagai nyala api;
  /// nama kategori lebih dapat dipercaya, jadi hasilnya ikon petir.
  CategoryIconData get iconData {
    final byName = categoryIconFor(nama);
    // Prioritaskan ikon yang dipilih admin (icon_name); gunakan pencocokan
    // kata kunci hanya sebagai fallback untuk kategori lama tanpa ikon.
    final IconData icon;
    if (iconName != 'grid_view') {
      icon = iconDataForName(iconName);
    } else if (byName != Icons.inventory_2_outlined) {
      icon = byName;
    } else {
      icon = iconDataForName(iconName);
    }
    return CategoryIconData(icon: icon, label: categoryShortLabel(nama));
  }
}

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected ? AppColors.moss : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: selected ? AppColors.moss : AppColors.border,
                  ),
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: selected ? AppColors.white : AppColors.forest,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.25,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.forest : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Material(
        color: selected ? AppColors.moss : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(
                color: selected ? AppColors.moss : AppColors.border,
              ),
            ),
            child: Text(
              label,
              maxLines: 1,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.white : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
