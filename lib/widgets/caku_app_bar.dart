import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

class CakuAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CakuAppBar({
    super.key,
    this.title = 'CAKU',
    this.subtitle,
    this.actions,
    this.showBack = false,
    this.bottom,
    this.leading,
    this.onCartTap,
    this.cartBadge = 0,
    this.alignStart = false,
  });

  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool showBack;

  final Widget? leading;
  final PreferredSizeWidget? bottom;

  final VoidCallback? onCartTap;
  final int cartBadge;

  /// Judul rata kiri, bukan tengah. Dipakai layar yang judulnya perlu
  /// sejajar dengan konten di bawah, misalnya "Kelola barang".
  final bool alignStart;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: !alignStart,
      automaticallyImplyLeading: false,
      leading:
          leading ??
          (showBack
              ? Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.sm),
                  child: CakuAppBarAction(
                    icon: Icons.arrow_back_rounded,
                    tooltip: 'Kembali',
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                )
              : null),
      titleSpacing: alignStart ? AppSpacing.lg : AppSpacing.sm,
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: alignStart
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: alignStart ? TextAlign.start : TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
              color: AppColors.textPrimary,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: alignStart ? TextAlign.start : TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
      actions: _buildActions(),
      actionsPadding: const EdgeInsets.only(right: AppSpacing.xs),
      bottom: bottom,
    );
  }

  List<Widget> _buildActions() {
    final items = <Widget>[
      ...?actions,
      if (onCartTap != null) CartButton(quantity: cartBadge, onTap: onCartTap!),
    ];
    // Jarak antar tombol disamakan dengan jarak tombol aksi di header beranda,
    // supaya deretan ikon tidak pernah menempel satu sama lain.
    return [
      for (final item in items) ...[item, const SizedBox(width: AppSpacing.sm)],
    ];
  }
}

/// Tombol ikon app bar dengan frame bulat putih, mengikuti gaya tombol aksi
/// di header beranda supaya ikon tetap kontras di atas latar halaman.
class CakuAppBarAction extends StatelessWidget {
  const CakuAppBarAction({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  /// Diameter frame, sama untuk semua tombol pojok atas di aplikasi.
  static const double size = 44;

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 21),
        style: appBarCircleButtonStyle,
      ),
    );
  }
}

/// Gaya lingkaran putih berbingkai tipis yang dipakai setiap tombol di pojok
/// atas layar. Ditaruh di satu tempat agar tombol kembali, keranjang, dan ikon
/// lain tidak pernah berbeda ukuran atau ketebalan bingkai.
final ButtonStyle appBarCircleButtonStyle = IconButton.styleFrom(
  backgroundColor: AppColors.white,
  foregroundColor: AppColors.forest,
  side: const BorderSide(color: AppColors.border),
  shape: const CircleBorder(),
);

/// Tombol lingkaran putih untuk tombol di luar app bar, misalnya yang
/// ditumpuk di atas foto header. Ukuran dan bingkainya sama dengan
/// [CakuAppBarAction] supaya setiap tombol pojok atas terlihat identik.
class CakuCircleButton extends StatelessWidget {
  const CakuCircleButton({
    super.key,
    required this.tooltip,
    required this.onTap,
    this.icon,
    this.child,
  });

  final String tooltip;
  final VoidCallback? onTap;
  final IconData? icon;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: CakuAppBarAction.size,
            height: CakuAppBarAction.size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: child ?? Icon(icon, color: AppColors.forest, size: 21),
          ),
        ),
      ),
    );
  }
}

class CartButton extends StatelessWidget {
  const CartButton({super.key, required this.quantity, required this.onTap});

  final int quantity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: CakuAppBarAction.size,
      height: CakuAppBarAction.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            onPressed: onTap,
            tooltip: 'Keranjang',
            icon: const Icon(Icons.shopping_cart_outlined, size: 21),
            style: appBarCircleButtonStyle,
          ),
          if (quantity > 0)
            Positioned(
              right: -2,
              top: -2,
              child: Container(
                constraints: const BoxConstraints(minWidth: 17),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.forest,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
                child: Text(
                  quantity > 99 ? '99+' : '$quantity',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 9,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.initials,
    this.onTap,
    this.radius = 18,
  });

  final String initials;
  final VoidCallback? onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: 'Profil saya',
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: CircleAvatar(
                radius: radius,
                backgroundColor: AppColors.forest,
                child: Text(
                  initials,
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: radius * 0.72,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
