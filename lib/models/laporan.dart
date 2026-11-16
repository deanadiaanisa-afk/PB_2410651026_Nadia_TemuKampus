// Model data satu laporan barang hilang atau ditemukan
class Laporan {
  final int id;
  final String jenis; // 'Hilang' atau 'Ditemukan'
  String namaBarang;
  String lokasi;
  String deskripsi;
  String imagePath; // kosong berarti belum ada foto
  String status; // 'Belum Ditemukan', 'Proses Klaim', atau 'Selesai'
  int? referensiBarangHilangId; // terhubung ke id laporan barang hilang

  Laporan({
    required this.id,
    required this.jenis,
    required this.namaBarang,
    required this.lokasi,
    required this.deskripsi,
    this.imagePath = '',
    this.status = 'Belum Ditemukan',
    this.referensiBarangHilangId,
  });
}
