import 'package:flutter/foundation.dart';

import '../core/storage/cart_storage.dart';
import '../models/item.dart';

class CartLine {
  CartLine({required this.item, this.quantity = 1});

  final Item item;
  int quantity;

  double get subtotal => item.hargaSewaHarian * quantity;

  Map<String, dynamic> toJson() {
    return {'item': item.toJson(), 'quantity': quantity};
  }

  static CartLine? fromJson(Map<String, dynamic> json) {
    final item = json['item'];
    if (item is! Map) return null;
    final quantity = json['quantity'];
    final parsedQuantity = quantity is int
        ? quantity
        : int.tryParse('${quantity ?? 1}') ?? 1;
    return CartLine(
      item: Item.fromJson(Map<String, dynamic>.from(item)),
      quantity: parsedQuantity < 1 ? 1 : parsedQuantity,
    );
  }
}

class CartController extends ChangeNotifier {
  CartController({CartStorage? storage}) : _storage = storage ?? CartStorage();

  final CartStorage _storage;
  final List<CartLine> _lines = [];

  List<CartLine> get lines => List.unmodifiable(_lines);
  bool get isEmpty => _lines.isEmpty;
  bool get isNotEmpty => _lines.isNotEmpty;

  int get totalQuantity =>
      _lines.fold(0, (total, line) => total + line.quantity);

  double get totalPerDay =>
      _lines.fold(0, (total, line) => total + line.subtotal);

  int quantityFor(int itemId) {
    for (final line in _lines) {
      if (line.item.id == itemId) return line.quantity;
    }
    return 0;
  }

  Future<void> restore() async {
    if (_lines.isNotEmpty) return;
    final saved = await _storage.read();
    if (saved.isEmpty) return;
    _lines.addAll(saved);
    notifyListeners();
  }

  bool add(Item item) {
    final line = _lineFor(item.id);
    if (line == null) {
      if (item.stok <= 0) return false;
      _lines.add(CartLine(item: item));
      _save();
      notifyListeners();
      return true;
    }
    return increment(item.id);
  }

  bool increment(int itemId) {
    final line = _lineFor(itemId);
    if (line == null) return false;
    if (line.quantity >= line.item.stok) return false;
    line.quantity += 1;
    _save();
    notifyListeners();
    return true;
  }

  void decrement(int itemId) {
    final line = _lineFor(itemId);
    if (line == null) return;
    if (line.quantity <= 1) {
      _lines.remove(line);
    } else {
      line.quantity -= 1;
    }
    _save();
    notifyListeners();
  }

  void remove(int itemId) {
    _lines.removeWhere((line) => line.item.id == itemId);
    _save();
    notifyListeners();
  }

  void clear() {
    if (_lines.isEmpty) return;
    _lines.clear();
    _save();
    notifyListeners();
  }

  void _save() {
    _storage.write(List<CartLine>.unmodifiable(_lines));
  }

  CartLine? _lineFor(int itemId) {
    for (final line in _lines) {
      if (line.item.id == itemId) return line;
    }
    return null;
  }
}
