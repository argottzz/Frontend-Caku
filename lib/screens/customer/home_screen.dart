import 'dart:async';

import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/network/api_exception.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../models/category.dart';
import '../../models/item.dart';
import '../../state/app_scope.dart';
import '../../widgets/caku_logo.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/caku_search_field.dart';
import '../../widgets/category_strip.dart';
import '../../widgets/forest_header.dart';
import '../../widgets/layout.dart';
import '../../widgets/state_views.dart';
import 'cart_screen.dart';
import 'catalog_screen.dart';
import 'item_detail_screen.dart';
import 'widgets/item_card.dart';
import '../shared/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _previewCount = 6;
  static const List<String> _bannerAssets = [
    'asset/images/onboarding/onboarding-1.jpg',
    'asset/images/onboarding/onboarding-2.jpg',
    'asset/images/onboarding/onboarding-3.jpg',
  ];

  List<Category> _categories = const [];
  List<Item> _items = const [];
  bool _loading = true;
  String? _error;

  final PageController _bannerController = PageController(viewportFraction: 1.0);
  Timer? _bannerTimer;

  @override
  void initState() {
    super.initState();
    _load();
    _startBannerAutoSlide();
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  void _startBannerAutoSlide() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_bannerController.hasClients) return;
      final next = (_bannerController.page?.round() ?? 0) + 1;
      final target = next % _bannerAssets.length;
      _bannerController.animateToPage(
        target,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final services = AppScope.read(context);
      final results = await Future.wait([
        services.catalog.categories(),
        services.catalog.items(page: 1, limit: _previewCount),
      ]);
      if (!mounted) return;
      setState(() {
        _categories = results[0] as List<Category>;
        _items = (results[1] as dynamic).items as List<Item>;
        _loading = false;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _loading = false;
      });
    } catch (error) {
      debugPrint('Beranda error: $error');
      if (!mounted) return;
      setState(() {
        _error = 'Terjadi kesalahan saat memuat beranda.';
        _loading = false;
      });
    }
  }

  void _openCatalog({int? categoryId, bool autofocus = false}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CatalogScreen(
          autofocusSearch: autofocus,
          initialCategoryId: categoryId,
        ),
      ),
    );
  }

  void _openDetail(Item item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ItemDetailScreen(initialItem: item),
      ),
    );
  }

  void _openCart() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const CartScreen()));
  }

  void _showBannerSheet(int index) {
    switch (index) {
      case 0:
        _showChecklistSheet();
      case 1:
        _showGuideSheet();
      case 2:
        _showTermsSheet();
    }
  }

  void _showChecklistSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Checklist Perlengkapan Wajib Camping',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Bingung mulai dari mana? Pastikan perlengkapan dasar ini sudah '
                'masuk ke daftar sewamu:',
                style: Theme.of(sheetContext).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              for (final line in const [
                'Tenda & Shelter (Kapasitas sesuai tim)',
                'Peralatan Masak & Makan (Kompor & nesting)',
                'Penerangan & Listrik (Lampu tenda & senter)',
                'Pakaian Hangat & Perlengkapan Pendukung',
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 20,
                        color: AppColors.forest,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          line,
                          style: Theme.of(sheetContext).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Lihat Semua Peralatan',
                onPressed: () {
                  Navigator.pop(sheetContext);
                  _openCatalog();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: const Text('Tutup'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showGuideSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Cara Mudah Menyewa Alat',
                      style: Theme.of(sheetContext).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    onPressed: () => Navigator.pop(sheetContext),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              const Divider(),
              const SizedBox(height: AppSpacing.md),
              for (final step in const [
                (
                  '1. Pilih Peralatan',
                  'Cari tenda atau alat yang dibutuhkan & tentukan tanggal sewa.',
                ),
                (
                  '2. Unggah Foto KTP',
                  'Lampirkan foto KTP sebagai syarat jaminan sewa.',
                ),
                (
                  '3. Bayar via QR Code',
                  'Pindai kode QR pada menu Scan QR atau detail transaksi untuk '
                      'konfirmasi otomatis.',
                ),
              ]) ...[
                Text(
                  step.$1,
                  style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  step.$2,
                  style: Theme.of(sheetContext).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              PrimaryButton(
                label: 'Mengerti',
                onPressed: () => Navigator.pop(sheetContext),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTermsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Syarat & Ketentuan Penyewaan',
                      style: Theme.of(sheetContext).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    onPressed: () => Navigator.pop(sheetContext),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              const Divider(),
              const SizedBox(height: AppSpacing.md),
              for (final item in const [
                (
                  'Jaminan Identitas',
                  'Penyewa wajib mengunggah foto KTP yang jelas dan membawa '
                      'KTP asli saat pengambilan barang.',
                ),
                (
                  'Batas Waktu Pengembalian',
                  'Keterlambatan pengembalian alat dikenakan biaya tambahan '
                      'sesuai tarif sewa harian.',
                ),
                (
                  'Kerusakan & Kehilangan',
                  'Penyewa bertanggung jawab atas kerusakan berat atau '
                      'hilangnya komponen alat selama masa sewa.',
                ),
              ]) ...[
                Text(
                  '* ${item.$1}',
                  style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.$2,
                  style: Theme.of(sheetContext).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              PrimaryButton(
                label: 'Saya Setuju',
                onPressed: () => Navigator.pop(sheetContext),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthScope.maybeOf(context)?.user;
    final cart = CartScope.of(context);
    final name = user?.nama.split(' ').first ?? 'Sobat CAKU';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomRefreshIndicator(
        onRefresh: _load,
        builder: (context, child, controller) => Stack(
          children: [
            child,
            Positioned(
              top: controller.value * 60,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: AppColors.forest,
                    value: controller.isLoading
                        ? null
                        : controller.value.clamp(0.0, 1.0),
                  ),
                ),
              ),
            ),
          ],
        ),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
              child: ForestHeader(
                hero: true,
                height: 190,
                eyebrow: 'Halo, $name',
                title: 'Siap berpetualang?',
                subtitle: 'Perlengkapan camping siap menemani perjalananmu.',
                actions: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const CakuLogoMark(size: 28),
                  ),
                  const Spacer(),
                  ForestHeaderAction(
                    icon: Icons.shopping_cart_outlined,
                    tooltip: 'Keranjang',
                    badgeCount: cart.totalQuantity,
                    onTap: _openCart,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ForestHeaderAction(
                    icon: Icons.person_outline_rounded,
                    tooltip: 'Profil',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProfileScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screen,
                AppSpacing.xl,
                AppSpacing.screen,
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CakuSearchField(
                    readOnly: true,
                    onTap: () => _openCatalog(autofocus: true),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _BannerCarousel(
                    controller: _bannerController,
                    assets: _bannerAssets,
                    onTap: _showBannerSheet,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (_categories.isNotEmpty) ...[
                    const SectionHeader(title: 'Kategori'),
                    const SizedBox(height: AppSpacing.md),
                    CategoryStrip(
                      categories: _categories,
                      padding: EdgeInsets.zero,
                      onSelect: (id) => _openCatalog(categoryId: id),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                  SectionHeader(
                    title: 'Rekomendasi',
                    actionLabel: 'Lihat semua',
                    onAction: () => _openCatalog(),
                  ),
                   const SizedBox(height: AppSpacing.sm),
                  _buildGrid(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    if (_loading) {
      return ItemGrid(
        itemCount: _previewCount,
        itemBuilder: (_, _) => const ItemCardSkeleton(),
      );
    }

    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _load);
    }

    if (_items.isEmpty) {
      return EmptyView(
        icon: Icons.terrain_rounded,
        title: 'Belum ada perlengkapan',
        message: 'Coba muat ulang nanti.',
        actionLabel: 'Muat ulang',
        onAction: _load,
      );
    }

    return ItemGrid(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return ItemCard(
          key: ValueKey(item.id),
          item: item,
          onTap: () => _openDetail(item),
        );
      },
    );
  }
}


class _BannerCarousel extends StatelessWidget {
  const _BannerCarousel({
    required this.controller,
    required this.assets,
    required this.onTap,
  });

  static const List<String> _badges = <String>[
    'TIPS PEMULA',
    'PANDUAN SEWA',
    'ATURAN SEWA',
  ];

  static const List<String> _titles = <String>[
    'Checklist Alat Wajib',
    'Cara Sewa & Scan QR',
    'Syarat & Ketentuan',
  ];

  static const List<String> _subtitles = <String>[
    'Panduan barang dasar sebelum mulai camping.',
    'Langkah cepat sewa hingga bayar otomatis.',
    'Info jaminan KTP & batas waktu kembali.',
  ];

  final PageController controller;
  final List<String> assets;
  final void Function(int index) onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 110,
          child: PageView.builder(
            controller: controller,
            itemCount: assets.length,
            itemBuilder: (context, index) => GestureDetector(
              onTap: () => onTap(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        assets[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.55),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: AppSpacing.md,
                        top: AppSpacing.md,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.forest.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            _badges[index],
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: AppSpacing.md,
                        right: AppSpacing.md,
                        bottom: AppSpacing.md,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _titles[index],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _subtitles[index],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.white.withValues(
                                        alpha: 0.85,
                                      ),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.pill,
                                ),
                              ),
                              child: const Text(
                                'Cek Info >',
                                style: TextStyle(
                                  color: AppColors.forest,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SmoothPageIndicator(
          controller: controller,
          count: assets.length,
          effect: const WormEffect(
            dotHeight: 8,
            dotWidth: 8,
            activeDotColor: AppColors.forest,
            dotColor: AppColors.border,
          ),
        ),
      ],
    );
  }
}
