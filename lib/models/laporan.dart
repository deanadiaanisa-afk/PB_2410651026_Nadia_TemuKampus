class Laporan {
  final int id;
  final String jenis; // 'Hilang' atau 'Ditemukan'
  String namaBarang;
  String lokasi;
  String deskripsi;
  String imagePath;
  String status; // 'Belum Ditemukan', 'Proses Klaim', 'Selesai'
  int? referensiBarangHilangId; // Terhubung ke ID Laporan Barang Hilang

  Laporan({
    required this.id,
    required this.jenis,
    required this.namaBarang,
    required this.lokasi,
    required this.deskripsi,
    required this.imagePath,
    this.status = 'Belum Ditemukan',
    this.referensiBarangHilangId,
  });
}