import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tubes_sahabatwarga_707012400068/cubit/laporan_cubit.dart';
import 'package:tubes_sahabatwarga_707012400068/db/database_helper.dart';
import 'package:tubes_sahabatwarga_707012400068/main.dart';
import 'package:tubes_sahabatwarga_707012400068/models/laporan.dart';

void main() {
  late Directory tempDirectory;
  late DatabaseHelper databaseHelper;
  late LaporanCubit laporanCubit;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp(
      'sahabatwarga_widget_test_',
    );
    databaseHelper = DatabaseHelper.forTesting(
      databasePath: path.join(tempDirectory.path, 'test.db'),
    );
  });

  tearDown(() async {
    await databaseHelper.close();
    await tempDirectory.delete(recursive: true);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    laporanCubit = LaporanCubit(databaseHelper: databaseHelper);
    await tester.runAsync(laporanCubit.muatLaporan);
    await tester.pumpWidget(SahabatWargaApp(laporanCubit: laporanCubit));
    await tester.pumpAndSettle();
  }

  testWidgets('a saved report is loaded into the history after app start', (
    tester,
  ) async {
    await tester.runAsync(
      () => databaseHelper.tambahLaporan(
        Laporan(
          id: null,
          judul: 'Laporan uji warga',
          kategori: 'Pencurian',
          lokasi: 'Ilir Timur I, Palembang',
          deskripsi: 'Keterangan laporan uji.',
          status: 'Menunggu',
          dibuatPada: DateTime.utc(2026, 12, 18),
        ),
      ),
    );
    await pumpApp(tester);

    await tester.tap(find.text('Riwayat').last);
    await tester.pumpAndSettle();

    expect(find.text('Laporan uji warga'), findsOneWidget);
    expect(find.text('1 laporan tercatat'), findsOneWidget);
  });

  testWidgets('the theme button switches the whole app to dark mode', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.byTooltip('Ganti ke mode gelap'));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.byType(NavigationBar))).brightness,
      Brightness.dark,
    );
    expect(find.byTooltip('Ganti ke mode terang'), findsOneWidget);
  });
}
