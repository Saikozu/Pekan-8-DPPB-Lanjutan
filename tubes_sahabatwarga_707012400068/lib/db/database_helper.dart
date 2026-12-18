import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../models/laporan.dart';

class DatabaseHelper {
  DatabaseHelper._internal([this._databasePath]);

  static final DatabaseHelper instance = DatabaseHelper._internal();

  @visibleForTesting
  factory DatabaseHelper.forTesting({required String databasePath}) {
    return DatabaseHelper._internal(databasePath);
  }

  static const _databaseName = 'sahabatwarga.db';
  static const _tableName = 'laporan_warga';

  final String? _databasePath;
  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String dbPath;
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
      dbPath = _databasePath ?? 'sahabatwarga_web.db';
    } else {
      if (Platform.isWindows || Platform.isLinux) {
        sqfliteFfiInit();
        databaseFactory = databaseFactoryFfi;
      }
      dbPath =
          _databasePath ??
          path.join(await databaseFactory.getDatabasesPath(), _databaseName);
    }

    return databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE $_tableName (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              judul TEXT NOT NULL,
              kategori TEXT NOT NULL,
              lokasi TEXT NOT NULL,
              deskripsi TEXT NOT NULL,
              status TEXT NOT NULL,
              dibuat_pada TEXT NOT NULL
            )
          ''');
        },
      ),
    );
  }

  Future<int> tambahLaporan(Laporan laporan) async {
    final db = await database;
    return db.insert(_tableName, laporan.toMap());
  }

  Future<List<Laporan>> ambilSemuaLaporan() async {
    final db = await database;
    final rows = await db.query(
      _tableName,
      orderBy: 'dibuat_pada DESC, id DESC',
    );
    return rows.map(Laporan.fromMap).toList();
  }

  @visibleForTesting
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
