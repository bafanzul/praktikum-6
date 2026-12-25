import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week3_todo/main.dart';
import 'package:week3_todo/providers/products_provider.dart';
import 'package:week3_todo/providers/stats_provider.dart';

void main() {
  testWidgets('ToDo dapat ditambah, dicentang, dan dihapus', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    expect(find.text('Belum ada tugas'), findsOneWidget);
    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '  Baca modul  ');
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.text('Baca modul')).style?.decoration,
      TextDecoration.lineThrough,
    );

    await tester.tap(find.byTooltip('Hapus Baca modul'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada tugas'), findsOneWidget);
  });

  testWidgets('Produk loading 2 detik, error, retry, dan refresh', (
    tester,
  ) async {
    var attempts = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          productsProvider.overrideWith(
            () => ProductsNotifier(shouldFail: () => attempts++ == 0),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.tap(find.byTooltip('Produk'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1999));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Keyboard'), findsNothing);

    await tester.pump(const Duration(milliseconds: 1));
    expect(find.text('Gagal terhubung ke server'), findsOneWidget);
    await tester.tap(find.text('Coba lagi'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Keyboard'), findsOneWidget);
    expect(find.text('Headset'), findsNothing);
    expect(attempts, 2);

    await tester.tap(find.byTooltip('Muat ulang produk'));
    await tester.pump();
    expect(find.text('Keyboard'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Headset'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsNothing);
  });

  testWidgets('Statistik menampilkan loading, error, retry, dan tiga item', (
    tester,
  ) async {
    var attempts = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          statsProvider.overrideWith(
            () => StatsNotifier(sample: () => attempts++ == 0 ? 0.1 : 0.9),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.tap(find.byTooltip('Statistik'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Gagal memuat statistik'), findsOneWidget);
    await tester.tap(find.text('Coba lagi'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(ListTile), findsNWidgets(3));
    expect(find.text('Total tugas: 8'), findsOneWidget);
  });
}
