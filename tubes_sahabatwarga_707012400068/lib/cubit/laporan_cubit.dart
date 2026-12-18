import 'package:flutter_bloc/flutter_bloc.dart';

import '../db/database_helper.dart';
import '../models/laporan.dart';

class LaporanCubit extends Cubit<List<Laporan>> {
  LaporanCubit({DatabaseHelper? databaseHelper})
    : _databaseHelper = databaseHelper ?? DatabaseHelper.instance,
      super(const []);

  final DatabaseHelper _databaseHelper;

  Future<void> muatLaporan() async {
    final laporan = await _databaseHelper.ambilSemuaLaporan();
    emit(List.unmodifiable(laporan));
  }

  Future<void> tambahLaporan({
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
  }) async {
    final laporanBaru = Laporan(
      id: null,
      judul: judul,
      kategori: kategori,
      lokasi: lokasi,
      deskripsi: deskripsi,
      status: 'Menunggu',
      dibuatPada: DateTime.now(),
    );
    await _databaseHelper.tambahLaporan(laporanBaru);
    await muatLaporan();
  }
}
