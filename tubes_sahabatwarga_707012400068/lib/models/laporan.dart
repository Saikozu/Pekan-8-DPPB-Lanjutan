class Laporan {
  const Laporan({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    required this.status,
    required this.dibuatPada,
  });

  final int? id;
  final String judul;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String status;
  final DateTime dibuatPada;

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'judul': judul,
      'kategori': kategori,
      'lokasi': lokasi,
      'deskripsi': deskripsi,
      'status': status,
      'dibuat_pada': dibuatPada.toIso8601String(),
    };
  }

  factory Laporan.fromMap(Map<String, Object?> map) {
    return Laporan(
      id: map['id'] as int,
      judul: map['judul'] as String,
      kategori: map['kategori'] as String,
      lokasi: map['lokasi'] as String,
      deskripsi: map['deskripsi'] as String,
      status: map['status'] as String,
      dibuatPada: DateTime.parse(map['dibuat_pada'] as String),
    );
  }
}
