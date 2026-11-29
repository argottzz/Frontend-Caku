import 'package:caku_app/core/theme/app_theme.dart';
import 'package:caku_app/widgets/reject_rental_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> openDialog(
    WidgetTester tester,
    void Function(String? reason) onResult,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  final reason = await showRejectRentalDialog(context);
                  onResult(reason);
                },
                child: const Text('Buka'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();
  }

  testWidgets('dialog penolakan menolak alasan kosong', (tester) async {
    String? result;
    await openDialog(tester, (reason) => result = reason);

    expect(find.text('Tolak pengajuan'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Tolak'));
    await tester.pumpAndSettle();

    expect(find.text('Alasan penolakan wajib diisi.'), findsOneWidget);
    expect(result, isNull);
    expect(find.text('Tolak pengajuan'), findsOneWidget);
  });

  testWidgets('dialog penolakan mengembalikan alasan yang sudah dirapikan', (
    tester,
  ) async {
    String? result;
    await openDialog(tester, (reason) => result = reason);

    await tester.enterText(
      find.byType(TextField),
      '  Bukti transfer tidak sesuai nominal  ',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Tolak'));
    await tester.pumpAndSettle();

    expect(result, 'Bukti transfer tidak sesuai nominal');
  });

  testWidgets('dialog penolakan bisa dibatalkan', (tester) async {
    String? result;
    await openDialog(tester, (reason) => result = reason);

    await tester.tap(find.widgetWithText(TextButton, 'Batal'));
    await tester.pumpAndSettle();

    expect(result, isNull);
    expect(find.text('Tolak pengajuan'), findsNothing);
  });
}
