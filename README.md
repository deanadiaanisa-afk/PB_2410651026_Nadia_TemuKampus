# TemuKampus

## Deskripsi
TemuKampus adalah aplikasi prototype untuk membantu mahasiswa dan warga kampus melaporkan barang hilang atau barang yang ditemukan. Masalah yang diangkat: barang hilang sulit dilacak, dan orang yang menemukan barang bingung harus melapor ke mana.

## Identitas
Nama: Nadianur Anisa
NIM: 2410651026
Kelas: B

## Milestone Saat Ini
Data Module v0.3

## Versi
v0.3 - Data Module

## Daftar Screen
- Login (form tervalidasi, simulasi)
- Home (data awal tampil dalam grid, tombol ke screen lain)
- Daftar Laporan (daftar data, filter, ubah, tandai selesai, hapus)
- Detail Barang (detail laporan dan formulir klaim)
- Lapor Barang / Ubah Laporan (form tambah dan ubah data)
- Profil Pengembang

## Alur Navigasi
- Login ke Home setelah input valid. Keluar di AppBar Home kembali ke Login.
- Home ke Lapor Barang, Daftar Laporan, Detail Barang (klik kartu), dan Profil Pengembang (ikon di AppBar).
- Daftar Laporan ke Detail Barang, Lapor Barang (tombol Tambah Laporan), dan Ubah Laporan (ikon ubah).
- Semua screen kembali dengan tombol kembali (Navigator.pop). Setelah kembali, Home dan Daftar menyegarkan data dengan setState.

## Model Data
Laporan:
- id (int)
- jenis (Hilang atau Ditemukan)
- namaBarang (String)
- lokasi (String)
- deskripsi (String)
- imagePath (String, kosong jika belum ada foto)
- status (Belum Ditemukan, Proses Klaim, atau Selesai)
- referensiBarangHilangId (int, opsional, menghubungkan laporan temuan dengan laporan hilang)

## Sumber Data
Data sementara di memori aplikasi menggunakan List di class LaporanRepository (lib/data/laporan_repository.dart), dengan empat data awal (mock data). Data kembali ke data awal ketika aplikasi dimuat ulang. Id baru dibuat dengan penghitung _nextId yang tidak direset ketika data dihapus.

## Fitur BAB 7
- Menambahkan model data sederhana dan local/mock data.
- Menampilkan daftar data menggunakan ListView.builder (Daftar Laporan) dan GridView.builder (Home).
- Menambahkan fitur tambah data (Create) melalui form Lapor Barang yang tervalidasi.
- Menambahkan fitur ubah data (Update) melalui form Ubah Laporan, tombol Tandai Selesai, dan formulir klaim.
- Menambahkan fitur hapus data (Delete) dengan dialog konfirmasi.
- Menambahkan empty state ketika data kosong.
- Menambahkan SnackBar sebagai user feedback.
- Memastikan navigasi BAB 5 dan Form & Validation BAB 6 tetap berjalan.

## Operasi CRUD
| Operasi | Di mana | Kode |
|---------|---------|------|
| Create | Lapor Barang, tombol Kirim Laporan | LaporanRepository.tambah, dipanggil dari _simpanLaporan |
| Read | Home (grid), Daftar Laporan (list), Detail Barang | LaporanRepository.berdasarkanJenis |
| Update | Ubah Laporan, Tandai Selesai, Klaim | LaporanRepository.ubah dan ubahStatus |
| Delete | Daftar Laporan, ikon hapus dan konfirmasi | LaporanRepository.hapus |

## Aturan Validasi
| Form | Input | Aturan |
|------|-------|--------|
| Login | Email | Wajib diisi dan mengandung @ |
| Login | Password | Wajib diisi dan minimal 6 karakter |
| Lapor Barang | Nama barang | Wajib diisi dan minimal 3 karakter |
| Lapor Barang | Lokasi | Wajib diisi, minimal 3 karakter, tidak berisi nomor telepon (8 angka atau lebih) |
| Lapor Barang | Deskripsi | Opsional, maksimal 200 karakter, tidak berisi nomor telepon |
| Klaim | Bukti kepemilikan | Wajib diisi dan minimal 10 karakter |

## Skenario Uji
- Data awal tampil (Read).
- Tambah data melalui form valid (Create).
- Ubah data melalui form edit, ubah status Selesai, dan klaim (Update).
- Hapus data dengan konfirmasi dan batal hapus (Delete).
- Empty state setelah semua data Barang Ditemukan dihapus.
- Navigasi tetap berjalan (Profil, Detail, Keluar).
- Form lama tetap berjalan (login kosong, form kosong, nama pendek, lokasi nomor telepon).

## Struktur Folder
```
lib/
  main.dart
  warna.dart
  models/
    laporan.dart
  data/
    laporan_repository.dart
  screens/
    login_page.dart
    home_page.dart
    daftar_laporan_page.dart
    detail_barang_page.dart
    lapor_barang_page.dart
    profil_page.dart
  widgets/
    foto_barang.dart
    status_chip.dart
    empty_state.dart
test/
  widget_test.dart
docs/
  ui-blueprint/
  screenshots/
```

## Cara Menjalankan
```
flutter pub get
flutter run -d chrome
```
Pengujian otomatis: `flutter test`. Untuk login, pakai data contoh (misalnya nama@email.com dan password contoh123). Login masih simulasi.

## Screenshot
Bukti skenario CRUD ada di folder docs/screenshots/bab7/.

![Daftar](docs/screenshots/bab7/03-daftar-read.png)
![Tambah](docs/screenshots/bab7/06-create-berhasil.png)
![Ubah](docs/screenshots/bab7/08-update-berhasil.png)
![Hapus](docs/screenshots/bab7/10-delete-dialog.png)
![Empty state](docs/screenshots/bab7/12-empty-state.png)

## Catatan Keamanan Data
Data yang digunakan merupakan data simulasi dan tidak memuat data pribadi nyata, API key, token, password, credential, atau data sensitif. Validasi menolak nomor telepon pada lokasi dan deskripsi. Login hanya memeriksa bentuk input dan tidak menyimpan password.

## Perubahan dari UI Blueprint
Tampilan mengalami revisi dari rancangan awal (warna biru tua, screen Login dan Detail, formulir klaim). Rinciannya ada di docs/ui-blueprint/REVISI_UI.md.

## Catatan Kendala
- Penyimpanan sementara (TEMP) Windows di drive C penuh (errno 112) sehingga kompilasi Flutter gagal. Solusi: mengalihkan variabel TEMP dan TMP ke drive D.
- Import login_page.dart sempat salah letak karena file berada di lib/screens/. Solusi: mengubah import menjadi screens/login_page.dart.
- Class Laporan sempat menimbulkan ambiguous import. Solusi: memisahkannya ke lib/models/laporan.dart.
- Data sebelumnya disimpan di HomePage dan dikirim lewat callback sehingga Daftar Laporan bergantung pada Home untuk menyegarkan tampilan. Solusi: memusatkan data di LaporanRepository dan memanggil setState setelah setiap aksi.
- Foto pada form masih simulasi (foto contoh), belum memakai kamera sungguhan.

## Catatan Penggunaan AI
AI digunakan untuk review project, menyusun struktur data dan CRUD, serta dokumentasi. Rincian dan daftar semua tool ada di AI_USAGE.md.

## Riwayat Versi
Lihat CHANGELOG.md.
