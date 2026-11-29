import 'package:caku_app/models/category.dart';
import 'package:caku_app/widgets/category_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('categoryIconFor', () {
    test('Listrik dan Perlengkapan memakai ikon berbeda', () {
      expect(categoryIconFor('Listrik'), Icons.bolt_outlined);
      expect(
        categoryIconFor('Listrik'),
        isNot(categoryIconFor('Perlengkapan')),
      );
    });

    test('kategori tanpa kata kunci tetap memakai ikon cadangan', () {
      expect(categoryIconFor('Lainnya'), Icons.inventory_2_outlined);
    });
  });

  testWidgets('kategori bergulir tampil dan bisa digeser di layar sempit', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final categories = [
      const Category(id: 1, nama: 'Tenda'),
      const Category(id: 2, nama: 'Sleeping Bag'),
      const Category(id: 3, nama: 'Cookware'),
      const Category(id: 4, nama: 'Lampu'),
      const Category(id: 5, nama: 'Pakaian'),
      const Category(id: 6, nama: 'Carrier'),
      const Category(id: 7, nama: 'Sepatu'),
      const Category(id: 8, nama: 'Botol'),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 320,
              child: CategoryStrip(
                categories: categories,
                padding: EdgeInsets.zero,
                onSelect: (_) {},
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Semua'), findsOneWidget);
    expect(find.byType(CategoryTile), findsWidgets);

    await tester.drag(find.byType(ListView), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Air'), findsOneWidget);
  });

  testWidgets('kategori muat dibagi rata tanpa perlu digeser', (tester) async {
    final categories = [
      for (var i = 1; i <= 3; i++) Category(id: i, nama: 'Kategori $i'),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 400,
              child: CategoryStrip(
                categories: categories,
                onSelect: (_) {},
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(CategoryTile), findsNWidgets(4));
  });
}
