# Revisi UI TemuKampus (setelah UI Blueprint BAB 4)

Tanggal: 3 November 2026

Tampilan aplikasi berubah dari UI Blueprint awal setelah pengembangan BAB 5 sampai 7. Dokumen ini mencatat perbedaannya dan alasannya, serta mengecek ulang kontras warna dengan rumus WCAG.

## Perbedaan Blueprint dan Implementasi

| Aspek | UI Blueprint (BAB 4) | Implementasi (v0.3) | Alasan |
|-------|----------------------|---------------------|--------|
| Screen | Home, Daftar Laporan, Lapor Barang, Profil | Ditambah Login dan Detail Barang | Aplikasi perlu mengenali pengguna, dan pengguna perlu melihat detail serta mengajukan klaim |
| Warna utama | Teal #00695C | Biru tua #1E3A8A | Perubahan identitas visual |
| Home | Judul, deskripsi, tiga tombol | Banner broadcast, dua tombol, grid barang ditemukan | Menampilkan data langsung agar pengguna melihat barang temuan |
| Daftar Laporan | Kartu dengan filter | Kartu dengan foto, status, dan aksi ubah/selesai/hapus | Mendukung CRUD (BAB 7) |
| Lapor Barang | Status, nama, lokasi | Ditambah foto, deskripsi, dan pencocokan laporan hilang | Melengkapi data laporan |
| Status laporan | Teks HILANG/DITEMUKAN | Teks Belum Ditemukan / Proses Klaim / Selesai dalam label berwarna | Tetap memakai teks, bukan hanya warna |
| Tombol | Utama terisi, sekunder garis tepi, tinggi 56 | Utama terisi, sekunder garis tepi, tinggi 48 | Disesuaikan dengan ukuran layar |

Prinsip Blueprint yang dipertahankan: satu aksi utama per screen, label tombol kata kerja + objek, status ditulis dengan teks, lokasi hanya lokasi umum, dan setiap screen punya jalan kembali.

## Kontras warna (WCAG 2.1, minimal 4,5:1)

| Pasangan | Rasio | Hasil |
|----------|-------|-------|
| Putih di atas biru utama #1E3A8A (AppBar, tombol) | 10,36:1 | Lulus |
| Teks #212121 di atas putih | 16,10:1 | Lulus |
| Teks sekunder #616161 di atas putih | 6,19:1 | Lulus |
| Teks sekunder #616161 di atas #E3F2FD | 5,42:1 | Lulus |
| Status Belum Ditemukan #BF360C di atas #FFF3E0 | 5,11:1 | Lulus |
| Status Proses Klaim #0D47A1 di atas #E3F2FD | 7,56:1 | Lulus |
| Status Selesai #1B5E20 di atas #E8F5E9 | 7,00:1 | Lulus |
| Putih di atas hijau #2E7D32 | 5,13:1 | Lulus |
| Merah hilang #C62828 di atas putih | 5,62:1 | Lulus |

Warna sebelum perbaikan yang tidak lulus:

| Pasangan lama | Rasio | Perbaikan |
|---------------|-------|-----------|
| Colors.grey #9E9E9E di atas putih (teks keterangan) | 2,68:1 | Diganti #616161 |
| Colors.green #4CAF50 di atas #E8F5E9 (label "Klik jika benar barang anda") | 2,47:1 | Diganti #1B5E20 |

## Design decision log (revisi)
- Keputusan: menyatukan semua warna di class Warna (lib/warna.dart) dan tema di main.dart.
- Alasan: warna konsisten di semua screen dan mudah dicek kontrasnya.
- Alternatif: menulis warna langsung di setiap widget. Tidak dipilih karena sulit dijaga konsisten dan mudah salah kontras.

## Catatan
Status laporan tidak hanya bergantung pada warna: setiap label memuat teks statusnya. Foto barang masih simulasi, dan login masih simulasi tanpa autentikasi.
