import '../models/laporan.dart';

// Penyimpanan data sementara di memori aplikasi (local/mock data).
// Semua operasi CRUD ada di sini supaya semua screen memakai satu sumber data.
// Data akan kembali ke data awal ketika aplikasi dimuat ulang.
class LaporanRepository {
  LaporanRepository._();

  // Data simulasi. Tidak memuat data pribadi yang nyata.
  static List<Laporan> _dataAwal() => [
        Laporan(
          id: 1,
          jenis: 'Hilang',
          namaBarang: 'Dompet Hitam Kulit',
          lokasi: 'Gedung Fasilkom - Lantai 2',
          deskripsi: 'Dompet berisi KTM, kartu ATM, dan catatan penting.',
          imagePath:
              'https://images.unsplash.com/photo-1627123424574-724758594e93?w=300',
        ),
        Laporan(
          id: 2,
          jenis: 'Ditemukan',
          namaBarang: 'Smartwatch Hitam',
          lokasi: 'Area Parkir Utama Kampus',
          deskripsi: 'Ditemukan smartwatch dekat pos satpam.',
          imagePath:
              'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300',
        ),
        Laporan(
          id: 3,
          jenis: 'Ditemukan',
          namaBarang: 'Kunci Motor Honda',
          lokasi: 'Kantin Gedung A',
          deskripsi: 'Kunci tertinggal di atas meja makan kantin.',
          imagePath:
              'https://images.unsplash.com/photo-1582139329536-e7284fece509?w=300',
        ),
        Laporan(
          id: 4,
          jenis: 'Hilang',
          namaBarang: 'Payung Biru',
          lokasi: 'Depan Gedung B',
          deskripsi: 'Payung lipat warna biru tua.',
        ),
      ];

  static final List<Laporan> _data = _dataAwal();

  // Id berikutnya tidak direset saat data dihapus, supaya setiap id unik
  static int _nextId = 5;

  // READ: semua data
  static List<Laporan> get semua => List.unmodifiable(_data);

  // READ: data berdasarkan jenis, yang terbaru di urutan paling atas
  static List<Laporan> berdasarkanJenis(String jenis) {
    return _data.where((item) => item.jenis == jenis).toList().reversed.toList();
  }

  // CREATE: menambah laporan baru
  static Laporan tambah({
    required String jenis,
    required String namaBarang,
    required String lokasi,
    required String deskripsi,
    String imagePath = '',
    int? referensiBarangHilangId,
  }) {
    final baru = Laporan(
      id: _nextId,
      jenis: jenis,
      namaBarang: namaBarang,
      lokasi: lokasi,
      deskripsi: deskripsi,
      imagePath: imagePath,
      referensiBarangHilangId: referensiBarangHilangId,
    );
    _nextId++;
    _data.add(baru);
    return baru;
  }

  // UPDATE: mengubah isi laporan
  static bool ubah(
    int id, {
    required String namaBarang,
    required String lokasi,
    required String deskripsi,
    required String imagePath,
  }) {
    final index = _data.indexWhere((item) => item.id == id);
    if (index == -1) return false;
    _data[index].namaBarang = namaBarang;
    _data[index].lokasi = lokasi;
    _data[index].deskripsi = deskripsi;
    _data[index].imagePath = imagePath;
    return true;
  }

  // UPDATE: mengubah status laporan
  static bool ubahStatus(int id, String statusBaru) {
    final index = _data.indexWhere((item) => item.id == id);
    if (index == -1) return false;
    _data[index].status = statusBaru;
    return true;
  }

  // DELETE: menghapus laporan
  static bool hapus(int id) {
    final index = _data.indexWhere((item) => item.id == id);
    if (index == -1) return false;
    _data.removeAt(index);
    return true;
  }

  // Mengembalikan data ke data awal (dipakai oleh pengujian)
  static void reset() {
    _data
      ..clear()
      ..addAll(_dataAwal());
    _nextId = 5;
  }
}
