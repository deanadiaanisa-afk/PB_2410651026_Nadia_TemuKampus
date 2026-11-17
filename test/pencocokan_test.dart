import 'package:flutter_test/flutter_test.dart';
import 'package:project_pb/models/laporan.dart';

void main() {
  group('UTS Test - Logika Pencocokan TemuKampus', () {
    test('Test 1: Ditemukan pasangan yang cocok (case-insensitive)', () {
      final List<Laporan> mockData = [
        Laporan(
          id: 1, // Menggunakan integer (int) sesuai model Laporan
          jenis: 'hilang',
          namaBarang: 'Dompet Hitam',
          lokasi: 'Perpustakaan',
          deskripsi: 'Dompet kulit warna hitam',
          imagePath: '',
          status: 'aktif',
        ),
        Laporan(
          id: 2, // Menggunakan integer (int)
          jenis: 'ditemukan',
          namaBarang: 'dompet hitam',
          lokasi: 'Kantin',
          deskripsi: 'Ketemu di atas meja kantin',
          imagePath: '',
          status: 'aktif',
        ),
      ];

      // Logika pencocokan sesuai instruksi soal UTS
      final hilangList = mockData.where((e) => e.jenis.toLowerCase() == 'hilang').toList();
      final temuList = mockData.where((e) => e.jenis.toLowerCase() == 'ditemukan').toList();
      
      bool isMatchFound = false;
      for (var hilang in hilangList) {
        for (var temu in temuList) {
          if (temu.namaBarang.toLowerCase().contains(hilang.namaBarang.toLowerCase()) ||
              hilang.namaBarang.toLowerCase().contains(hilang.namaBarang.toLowerCase())) {
            isMatchFound = true;
          }
        }
      }

      expect(isMatchFound, true);
    });

    test('Test 2: Tidak ada pasangan yang cocok', () {
      final List<Laporan> mockData = [
        Laporan(
          id: 1,
          jenis: 'hilang',
          namaBarang: 'Kunci Motor',
          lokasi: 'Parkiran',
          deskripsi: 'Kunci Honda',
          imagePath: '',
          status: 'aktif',
        ),
        Laporan(
          id: 2,
          jenis: 'ditemukan',
          namaBarang: 'Tumbler Biru',
          lokasi: 'Lab Komputer',
          deskripsi: 'Tupperware',
          imagePath: '',
          status: 'aktif',
        ),
      ];

      final hilangList = mockData.where((e) => e.jenis.toLowerCase() == 'hilang').toList();
      final temuList = mockData.where((e) => e.jenis.toLowerCase() == 'ditemukan').toList();
      
      bool isMatchFound = false;
      for (var hilang in hilangList) {
        for (var temu in temuList) {
          if (temu.namaBarang.toLowerCase().contains(hilang.namaBarang.toLowerCase()) ||
              hilang.namaBarang.toLowerCase().contains(temu.namaBarang.toLowerCase())) {
            isMatchFound = true;
          }
        }
      }

      expect(isMatchFound, false);
    });
  });
}