import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:master_plan/main.dart';
import 'package:master_plan/praktikum1.dart';
import 'package:master_plan/praktikum2.dart';

void main() {
  testWidgets('Model-View menyimpan deskripsi dan status di layar', (
    tester,
  ) async {
    await tester.pumpWidget(const ModelViewApp());
    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pump();
    await tester.enterText(find.byType(TextFormField), 'Baca modul');
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(find.text('Baca modul'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });

  testWidgets('InheritedNotifier memperbarui footer', (tester) async {
    await tester.pumpWidget(const InheritedPlanApp());
    expect(find.text('0 dari 0 tugas selesai'), findsOneWidget);

    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pumpAndSettle();
    expect(find.text('0 dari 1 tugas selesai'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.text('1 dari 1 tugas selesai'), findsOneWidget);
  });

  testWidgets('rute berbagi progres dan nama rencana boleh sama', (
    tester,
  ) async {
    await tester.pumpWidget(const MasterPlanApp());

    for (var index = 0; index < 2; index++) {
      await tester.enterText(find.byType(TextField), 'Kuliah');
      await tester.tap(find.byTooltip('Simpan rencana'));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('Kuliah').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Baca modul');
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('1 dari 1 tugas selesai'), findsOneWidget);
    expect(find.text('0 dari 0 tugas selesai'), findsOneWidget);

    await tester.tap(find.text('Kuliah').last);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kuliah').first);
    await tester.pumpAndSettle();
    expect(find.text('Baca modul'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });
}
