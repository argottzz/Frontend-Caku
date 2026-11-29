import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../state/cart_controller.dart';

class CartStorage {
  static const String _key = 'caku_cart';

  Future<List<CartLine>> read() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.trim().isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map>()
          .map((row) => CartLine.fromJson(Map<String, dynamic>.from(row)))
          .whereType<CartLine>()
          .toList(growable: false);
    } catch (error) {
      debugPrint('CartStorage.read gagal: $error');
      return const [];
    }
  }

  Future<void> write(List<CartLine> lines) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (lines.isEmpty) {
        await prefs.remove(_key);
        return;
      }
      final encoded = jsonEncode(
        lines.map((line) => line.toJson()).toList(growable: false),
      );
      await prefs.setString(_key, encoded);
    } catch (error) {
      debugPrint('CartStorage.write gagal: $error');
    }
  }

  Future<void> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (error) {
      debugPrint('CartStorage.clear gagal: $error');
    }
  }
}
