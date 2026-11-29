import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color forest = Color(0xFF17322E);
  static const Color forestDeep = Color(0xFF10241F);
  static const Color moss = Color(0xFF27524B);

  static const Color orange = moss;
  static const Color cream = Color(0xFFF7FAF8);

  static const Color pine = Color(0xFF10241F);
  static const Color sage = Color(0xFFA8C0B6);
  static const Color sageLight = Color(0xFFC5D7D0);
  static const Color mist = Color(0xFFEAF3EF);
  static const Color sand = Color(0xFFEAF3EF);
  static const Color bark = Color(0xFF657772);

  static const Color white = Color(0xFFFFFFFF);
  static const Color nearBlack = Color(0xFF172622);
  static const Color gray = Color(0xFF657772);
  static const Color lightGray = Color(0xFFC5D7D0);

  static const Color background = Color(0xFFDCEBE6);
  static const Color surface = Color(0xFFF7FAF8);
  static const Color surfaceMuted = Color(0xFFEAF3EF);
  static const Color border = Color(0xFFC5D7D0);
  static const Color controlBorder = Color(0xFF657772);
  static const Color focusBorder = forest;
  static const Color errorBorder = Color(0xFFB54747);

  static const Color textPrimary = Color(0xFF172622);
  static const Color textSecondary = Color(0xFF657772);

  /// Teks keterangan sekunder di atas kartu. textSecondary terlalu pudar untuk
  /// ukuran 12px di latar surface, jadi keterangan (stok, denda, harga asli)
  /// memakai nada ini agar tetap terbaca tanpa mengalahkan judul barang.
  static const Color textBody = Color(0xFF3D4F4A);
  static const Color textOnDark = white;
  static const Color textOnOrange = white;
  static const Color accentText = Color(0xFF27524B);
  static const Color decorativeIcon = Color(0xFF8A9B95);

  static const Color pendingBg = Color(0xFFFBF0DF);
  static const Color pendingText = Color(0xFF8A5717);
  static const Color approvedBg = Color(0xFFE3F0E9);
  static const Color approvedText = Color(0xFF28734E);
  static const Color ongoingBg = Color(0xFFE6EFF3);
  static const Color ongoingText = Color(0xFF356B83);
  static const Color overdueBg = Color(0xFFFBEEEE);
  static const Color overdueText = Color(0xFFB54747);
  static const Color completedBg = Color(0xFF17322E);
  static const Color completedText = white;
  static const Color rejectedBg = Color(0xFFFBEEEE);
  static const Color rejectedText = Color(0xFFB54747);

  static const Color success = Color(0xFF28734E);
  static const Color successSurface = Color(0xFFE3F0E9);
  static const Color warning = Color(0xFFA66A24);
  static const Color warningText = Color(0xFF8A5717);
  static const Color warningSurface = Color(0xFFFBF0DF);
  static const Color error = Color(0xFFB54747);
  static const Color errorSurface = Color(0xFFFBEEEE);
  static const Color info = Color(0xFF356B83);
  static const Color infoSurface = Color(0xFFE6EFF3);

  static const Color forestSurface = Color(0xFFE3F0E9);
  static const Color orangeSurface = Color(0xFFEAF3EF);

  static const Color disabledSurface = Color(0xFFEAF3EF);
  static const Color disabledText = Color(0xFF657772);

  static const Color elevated = Color(0xFFF7FAF8);
}
