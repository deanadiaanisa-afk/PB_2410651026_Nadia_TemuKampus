# CHANGELOG

## v0.3 - Data Module
Tanggal: 2026-11-03

Perubahan:
- Menambahkan rancangan model data Laporan (id, jenis, namaBarang, lokasi, deskripsi, imagePath, status, referensiBarangHilangId).
- Menambahkan local/mock data berupa list di memori melalui class LaporanRepository (lib/data/laporan_repository.dart) dengan 4 data simulasi.
- Menampilkan daftar data menggunakan ListView.builder (Daftar Laporan) dan GridView.builder (Home), dengan filter Barang Ditemukan dan Barang Hilang.
- Menambahkan fitur tambah data (create) melalui form Lapor Barang yang tervalidasi.
- Menambahkan fitur ubah data (update) melalui form Ubah Laporan, ubah status menjadi Selesai, dan status Proses Klaim melalui formulir klaim dan pencocokan laporan.
- Menambahkan fitur hapus data (delete) dengan dialog konfirmasi.
- Menambahkan empty state (widget EmptyState) ketika data kosong.
- Menambahkan SnackBar sebagai user feedback untuk tambah, ubah, hapus, dan klaim.
- Melengkapi validasi form Lapor Barang: nama dan lokasi minimal 3 karakter, lokasi dan deskripsi tidak boleh berisi nomor telepon, deskripsi maksimal 200 karakter.
- Menambahkan validasi bukti kepemilikan minimal 10 karakter pada formulir klaim.
- Memisahkan widget bersama ke lib/widgets/ (FotoBarang, StatusChip, EmptyState).
- Menambahkan tombol Profil Pengembang dan Keluar pada AppBar Home, sehingga semua screen dapat dijangkau.
- Memperbaiki kontras warna teks (teks abu-abu dan label hijau) agar memenuhi 4,5:1.
- Menghapus dependency image_picker yang belum dipakai (foto masih simulasi).
- Memperbarui widget_test.dart (16 pengujian: login, validasi, CRUD, empty state, navigasi).
- Memperbarui README.md, CHANGELOG.md, dan AI_USAGE.md.
- Memastikan navigasi BAB 5 dan Form & Validation BAB 6 tetap berjalan.

Bukti:
- Screenshot aplikasi berjalan dan bukti skenario CRUD tersedia.
- Commit Git tersedia.
- AI_USAGE.md tersedia.

## v0.2 - Form & Validation
Tanggal: 2026-10-27

Perubahan:
- Menambahkan screen Login dengan form tervalidasi (email wajib diisi dan mengandung @, password minimal 6 karakter).
- Memisahkan class Laporan ke lib/models/laporan.dart.
- Mengubah form Lapor Barang menggunakan Form, GlobalKey<FormState>, dan TextFormField dengan validasi wajib diisi.
- Menambahkan screen Detail Barang dengan formulir klaim kepemilikan.
- Menambahkan simulasi pengambilan foto barang menggunakan foto contoh.
- Menambahkan pesan error validasi dan SnackBar sebagai user feedback.
- Menggunakan state sederhana (setState) untuk memperbarui daftar.
- Mengubah tampilan menjadi tema biru.

Bukti:
- Screenshot aplikasi berjalan tersedia.
- Commit Git tersedia.
- AI_USAGE.md tersedia.

## v0.1 - Navigation
Tanggal: 2026-10-20

Perubahan:
- Menambahkan empat screen: Home, Daftar Laporan, Lapor Barang, dan Profil Pengembang.
- Menambahkan navigasi dari Home ke screen lain menggunakan Navigator.push.
- Menambahkan tombol kembali menggunakan Navigator.pop.
- Menambahkan event handling pada tombol menggunakan onPressed.
- Menambahkan input pengguna sederhana menggunakan TextField dan SegmentedButton.
- Menambahkan respons sederhana menggunakan SnackBar.
- Menambahkan filter pada Daftar Laporan (Semua, Hilang, Ditemukan).
- Memisahkan setiap screen ke folder lib/screens/.
- Menerapkan warna dan tombol sesuai Style Guide UI Blueprint.
- Memperbarui widget_test.dart untuk menguji navigasi dan input.
- Memperbarui README dengan daftar screen, alur navigasi, dan cara menjalankan.

Bukti:
- Screenshot aplikasi berjalan tersedia di docs/screenshots/.
- Commit Git tersedia.

## UI Blueprint - Design Milestone
Tanggal: 2026-10-13

Perubahan:
- Menentukan empat screen utama dan membuat wireframe untuk setiap screen.
- Membuat alur maju dan alur kembali antar screen.
- Membuat style guide sederhana dan checklist accessibility dasar.
- Menulis design decision log.
- Menyimpan artefak desain pada folder docs/ui-blueprint/.

## v0.0 - Prototype
Tanggal: 2026-10-06

Perubahan:
- Membuat halaman home/profil sederhana.
- Menambahkan nama aplikasi, deskripsi, dan identitas pengembang.
- Menambahkan fitur awal dan risiko privasi.
- Menambahkan tombol interaktif dengan SnackBar.
- Menjalankan aplikasi melalui Flutter Web/Chrome.
