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
          label: categoryShortLabel(category.nama),
          icon: iconDataForName(category.iconName),
          selected: selectedId == category.id,
          onTap: () => onSelect(category.id),
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - padding.horizontal;
        // Tampilkan tepat 6 tile per layar; sisanya dapat digeser horizontal.
        final tileWidth = width / 6;

        return SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: padding.add(const EdgeInsets.only(right: 16)),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) => SizedBox(
              width: tileWidth,
              child: items[index],
            ),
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
  if (n.contains('listrik')) return Icons.bolt_outlined;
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
    case 'backpack':
      return Icons.backpack_outlined;
    case 'fire':
      return Icons.local_fire_department_outlined;
    case 'light':
      return Icons.lightbulb_outline_rounded;
    case 'bed':
      return Icons.bed_outlined;
    case 'sleep':
      return Icons.airline_seat_flat_outlined;
    case 'cook':
      return Icons.restaurant_outlined;
    case 'chair':
      return Icons.chair_outlined;
    case 'table':
      return Icons.table_restaurant_outlined;
    case 'clothes':
      return Icons.checkroom_outlined;
    case 'shoe':
      return Icons.directions_walk_rounded;
    case 'water':
      return Icons.water_drop_outlined;
    default:
      return Icons.inventory_2_outlined;
  }
}

const List<({String name, IconData icon, String label})>
    availableCategoryIcons =
    <({String name, IconData icon, String label})>[
  (name: 'tent', icon: Icons.change_history_rounded, label: 'Tenda'),
  (name: 'backpack', icon: Icons.backpack_outlined, label: 'Tas'),
  (name: 'fire', icon: Icons.local_fire_department_outlined, label: 'Kompor'),
  (name: 'light', icon: Icons.lightbulb_outline_rounded, label: 'Lampu'),
  (name: 'bed', icon: Icons.bed_outlined, label: 'Matras'),
  (name: 'sleep', icon: Icons.airline_seat_flat_outlined, label: 'Tidur'),
  (name: 'cook', icon: Icons.restaurant_outlined, label: 'Masak'),
  (name: 'chair', icon: Icons.chair_outlined, label: 'Kursi'),
  (name: 'table', icon: Icons.table_restaurant_outlined, label: 'Meja'),
  (name: 'clothes', icon: Icons.checkroom_outlined, label: 'Pakaian'),
  (name: 'shoe', icon: Icons.directions_walk_rounded, label: 'Sepatu'),
  (name: 'water', icon: Icons.water_drop_outlined, label: 'Air'),
  (name: 'inventory', icon: Icons.inventory_2_outlined, label: 'Umum'),
];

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
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: selected ? AppColors.moss : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: selected ? AppColors.moss : AppColors.border,
                  ),
                ),
                child: Icon(
                  icon,
                  size: 24,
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
