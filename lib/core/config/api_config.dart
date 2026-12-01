abstract final class ApiConfig {
  static const String productionOrigin =
      'https://backend-caku-production.up.railway.app';

  static const String _override = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    final override = _override.trim();
    if (override.isNotEmpty) return normalize(override);

    // Default ke server produksi agar `flutter run` langsung bisa dipakai
    // tanpa --dart-define. Untuk backend lokal, override via
    // --dart-define=API_BASE_URL=http://localhost:8000
    return normalize(productionOrigin);
  }

  static String normalize(String origin) {
    final trimmed = origin.trim().replaceAll(RegExp(r'/+$'), '');
    if (trimmed.endsWith('/api')) return trimmed;
    return '$trimmed/api';
  }
}
