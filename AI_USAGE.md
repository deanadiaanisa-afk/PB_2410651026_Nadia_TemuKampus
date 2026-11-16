# AI_USAGE

Saya memakai lebih dari satu tool AI selama perkuliahan. Semua penggunaan yang signifikan dicatat di bawah ini.

## Pertemuan 7 - Data Module v0.3
Tool AI yang Digunakan: Claude
Peran AI: L2 Scaffolder dan L3 Reviewer
Tanggal: 3 November 2026

Tujuan Penggunaan: Meninjau project saya terhadap modul BAB 3 sampai 6, lalu membantu menyusun Data Module v0.3: model data, local/mock data, CRUD, empty state, dan dokumentasi.

Bagian yang Dibantu: lib/data/laporan_repository.dart, lib/widgets/, penyempurnaan screen (daftar, detail, form tambah dan ubah, home, profil), widget_test.dart, dan draf README, CHANGELOG, serta laporan.

Saran AI yang Digunakan:
- Memusatkan data di class LaporanRepository (list di memori dengan _nextId) agar semua screen memakai satu sumber data
- Memakai form yang sama untuk tambah dan ubah data
- Menambahkan dialog konfirmasi sebelum menghapus
- Memisahkan widget bersama (FotoBarang, StatusChip, EmptyState) ke lib/widgets/
- Melengkapi validasi form Lapor Barang (minimal 3 karakter dan tanpa nomor telepon)
- Menyesuaikan dokumen yang tidak sesuai dengan kode (kamera simulasi, bukan image_picker)

Modifikasi atau Verifikasi Mahasiswa:
- Menjalankan aplikasi di Chrome dan menguji semua skenario CRUD, empty state, navigasi, dan form lama
- Menjalankan flutter analyze dan flutter test
- Memeriksa data mock tidak memuat data pribadi nyata
- Memeriksa tidak ada credential atau data sensitif di repository dan screenshot
- [Tambahkan bagian yang Anda ubah sendiri dari draf AI, misalnya data awal, teks pesan, atau aturan validasi]

Bagian yang Saya Pahami:
- Model Laporan menyimpan satu data, dan list di LaporanRepository menyimpan banyak data sementara di memori
- Create memakai add pada list, Update mengubah field objek yang sama, Delete memakai removeAt
- Setelah data berubah, saya memanggil setState supaya tampilan digambar ulang
- ListView.builder membuat item daftar dari list, dan empty state muncul ketika list kosong
- Dialog konfirmasi mencegah data terhapus tanpa sengaja
- _nextId tidak direset ketika data dihapus agar setiap id unik
- Controller di-dispose, dan mounted dicek sebelum memakai context

Status Akhir: Selesai

## Pertemuan 6 - Form & Validation v0.2
Tool AI yang Digunakan: Google Gemini dan Claude

Google Gemini (sesuai catatan saya sebelumnya):
- Peran: Explainer, Debugging Assistant, dan Code Reviewer
- Tujuan: membantu menyelesaikan error kompilasi disk space (errno = 112) dan pengalihan variabel lingkungan TEMP Windows, menyusun validasi form TextFormField, serta memisahkan model Laporan ke lib/models/laporan.dart untuk mengatasi ambiguous import
- Bagian yang dibantu: lapor_barang_page.dart, daftar_laporan_page.dart, dan pemindahan direktori Temp
- Modifikasi atau verifikasi saya: menyesuaikan field form dengan konteks TemuKampus, menguji validasi di Chrome, dan menguji pengiriman data dari form ke daftar laporan

Claude:
- Peran: Scaffolder dan Explainer
- Tujuan: menyusun draf form Lapor Barang dengan validasi, widget_test.dart, dan dokumen BAB 6, serta menjelaskan Form, validator, setState, dispose, dan mounted
- Modifikasi atau verifikasi saya: menjalankan dan menguji skenario validasi, flutter analyze, flutter test, commit, dan push

Status Akhir: Selesai

## Pertemuan 5 - Navigation v0.1
Tool AI yang Digunakan: Claude
Peran AI: L2 Scaffolder dan Explainer
Tanggal: 20 Oktober 2026

Tujuan Penggunaan: Membantu menyusun kerangka kode Navigation v0.1 dari UI Blueprint saya, dan menjelaskan cara kerja Navigator, onPressed, TextField, serta StatefulWidget.

Bagian yang Dibantu: Struktur lib/screens/, HomePage, DaftarLaporanPage, LaporBarangPage, ProfilPage, tema warna, widget_test.dart, dan draf README, CHANGELOG.

Saran AI yang Digunakan:
- Memisahkan screen ke folder lib/screens/
- Memakai Navigator.push dengan MaterialPageRoute dan Navigator.pop
- Memakai TextEditingController dan dispose() pada screen input
- Memakai SnackBar sebagai respons setelah laporan dikirim

Modifikasi atau Verifikasi Mahasiswa:
- Menentukan keempat screen dan alurnya dari UI Blueprint buatan saya
- Menjalankan aplikasi di Chrome dengan flutter run -d chrome
- Menguji setiap tombol: Home ke tiga screen lain dan kembali, tombol Batal, tombol Kembali ke Beranda, filter, dan input kosong
- Menjalankan flutter test sampai lulus
- Memastikan fitur dari Prototype v0.0 tetap berjalan (nama aplikasi dan deskripsi di Home, fitur awal di Lapor Barang, identitas dan privasi di Profil)
- Memeriksa tidak ada credential atau data sensitif di repository

Bagian yang Saya Pahami:
- Navigator.push membuka screen baru, Navigator.pop kembali ke screen sebelumnya
- onPressed berisi aksi saat tombol ditekan
- TextField dibaca nilainya lewat TextEditingController
- LaporBarangPage memakai StatefulWidget karena ada controller dan pilihan status yang berubah, dan controller dilepas di dispose()

Status Akhir: Selesai

## Pertemuan 4 - UI Blueprint
Tool: Claude
Peran: Brainstorming dan Reviewer, juga membantu draf dokumen dan gambar wireframe
Saran yang dipakai: empat screen, label tombol kata kerja + objek, status memakai teks dan warna
Keputusan saya: ide aplikasi, target pengguna, risiko privasi, warna #00695C setelah cek kontras, dan catatan privasi di tiga screen
Status: Selesai

## Pertemuan 3 - Prototype v0.0
Tool: Claude
Peran: L1 Explainer dan L2 Scaffolder
Yang dibantu AI: penjelasan struktur project dan error terminal, kerangka kode Prototype v0.0, draf dokumen, perbaikan file test
Yang saya kerjakan sendiri: ide aplikasi dan isi tampilan, menjalankan aplikasi, flutter test, commit dan push, pemeriksaan credential

## Riwayat Pertemuan 2
- Menjelaskan error disk penuh saat flutter pub get: saya cek sisa ruang dengan Get-PSDrive C, lalu membersihkan file, dan mengulang perintah sampai berhasil.
- Langkah membuat repository dan push ke GitHub: saya jalankan sendiri di terminal dan cek hasilnya di halaman GitHub.
- Merangkum isi slide Pertemuan 2: saya cocokkan dengan slide dosen.

## Pernyataan
Saya memahami kode yang dikumpulkan dan dapat menjelaskannya. Tidak ada API key, token, password, atau data pribadi yang dimasukkan ke AI.
