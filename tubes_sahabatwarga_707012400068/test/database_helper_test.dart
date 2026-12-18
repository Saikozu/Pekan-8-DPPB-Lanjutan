import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tubes_sahabatwarga_707012400068/db/database_helper.dart';
import 'package:tubes_sahabatwarga_707012400068/models/laporan.dart';

void main() {
  late Directory tempDirectory;
  late String databasePath;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp(
      'sahabatwarga_database_test_',
    );
    databasePath = path.join(tempDirectory.path, 'laporan.db');
  });

  tearDown(() async {
    await tempDirectory.delete(recursive: true);
  });

  test('creates a report and reads it after reopening the database', () async {
    final helper = DatabaseHelper.forTesting(databasePath: databasePath);
    final laporan = Laporan(
      id: null,
      judul: 'Gangguan keamanan lingkungan',
      kategori: 'Keamanan Lingkungan',
      lokasi: 'Ilir Timur I, Palembang',
      deskripsi: 'Ada aktivitas mencurigakan di sekitar lingkungan.',
      status: 'Menunggu',
      dibuatPada: DateTime.utc(2026, 12, 18, 15),
    );

    try {
      final id = await helper.tambahLaporan(laporan);
      expect(id, greaterThan(0));
      await helper.close();

      final reopenedHelper = DatabaseHelper.forTesting(
        databasePath: databasePath,
      );
      try {
        final savedReports = await reopenedHelper.ambilSemuaLaporan();
        expect(savedReports, hasLength(1));
        expect(savedReports.single.id, id);
        expect(savedReports.single.judul, laporan.judul);
        expect(savedReports.single.kategori, laporan.kategori);
        expect(savedReports.single.lokasi, laporan.lokasi);
        expect(savedReports.single.deskripsi, laporan.deskripsi);
        expect(savedReports.single.status, laporan.status);
        expect(savedReports.single.dibuatPada, laporan.dibuatPada);
      } finally {
        await reopenedHelper.close();
      }
    } finally {
      await helper.close();
    }
  });
}
