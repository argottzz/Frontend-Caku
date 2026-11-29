import 'package:flutter/foundation.dart';

abstract final class ApiConfig {
  static const String productionOrigin =
      'https://backend-caku-production.up.railway.app';

  static const String _override = String.fromEnvironment('API_BASE_URL');

  static const String _androidDebugOrigin = 'http://10.0.2.2:8000';
  static const String _hostDebugOrigin = 'http://localhost:8000';

  static String get baseUrl {
    final override = _override.trim();
    if (override.isNotEmpty) return normalize(override);

    if (!kDebugMode) return normalize(productionOrigin);

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return normalize(_androidDebugOrigin);
    }

    return normalize(_hostDebugOrigin);
  }

  static String normalize(String origin) {
    final trimmed = origin.trim().replaceAll(RegExp(r'/+$'), '');
    if (trimmed.endsWith('/api')) return trimmed;
    return '$trimmed/api';
  }
}
