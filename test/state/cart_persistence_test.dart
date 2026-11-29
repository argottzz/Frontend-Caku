import 'package:caku_app/models/item.dart';
import 'package:caku_app/state/cart_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Item sampleItem() => const Item(
  id: 1,
  idKategori: 1,
  namaKategori: 'Tenda dan Shelter',
  nama: 'Tenda Dome 4P',
  deskripsi: 'Tenda kapasitas 4 orang',
  imageUrl: 'https://res.cloudinary.com/demo/tenda.png',
  stok: 4,
  hargaSewaHarian: 50000,
  dendaHarian: 10000,
  originalPrice: 500000,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('CartLine dapat diserialisasi dan dibaca kembali', () {
    final line = CartLine(item: sampleItem(), quantity: 3);

    final restored = CartLine.fromJson(line.toJson());

    expect(restored, isNotNull);
    expect(restored!.quantity, 3);
    expect(restored.item.id, 1);
    expect(restored.item.nama, 'Tenda Dome 4P');
    expect(restored.item.hargaSewaHarian, 50000);
    expect(restored.item.originalPrice, 500000);
    expect(restored.subtotal, 150000);
  });

  test('CartLine.fromJson mengembalikan null untuk data rusak', () {
    expect(CartLine.fromJson(const {'quantity': 2}), isNull);
  });

  test('perubahan keranjang tersimpan dan dipulihkan', () async {
    final cart = CartController();
    cart.add(sampleItem());
    cart.increment(1);
    await pumpEventQueue();

    final restored = CartController();
    expect(restored.isEmpty, isTrue);
    await restored.restore();

    expect(restored.lines.length, 1);
    expect(restored.quantityFor(1), 2);
    expect(restored.totalQuantity, 2);
  });

  test('mengosongkan keranjang menghapus penyimpanan', () async {
    final cart = CartController();
    cart.add(sampleItem());
    await pumpEventQueue();

    cart.clear();
    await pumpEventQueue();

    final restored = CartController();
    await restored.restore();
    expect(restored.isEmpty, isTrue);
  });
}
