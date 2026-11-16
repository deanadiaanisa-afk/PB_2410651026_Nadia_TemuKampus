import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_pb/data/laporan_repository.dart';
import 'package:project_pb/main.dart';

// ---------- Fungsi bantu ----------

// Login dengan data contoh, lalu masuk ke Home
Future<void> loginDulu(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.enterText(find.byType(TextFormField).at(0), 'nama@email.com');
  await tester.enterText(find.byType(TextFormField).at(1), 'contoh123');
  await tester.tap(find.text('Login'));
  await tester.pumpAndSettle();
}

// Menekan teks tertentu, lalu menunggu animasi dan SnackBar muncul
Future<void> tekan(WidgetTester tester, String teks) async {
  await tester.ensureVisible(find.text(teks));
  await tester.tap(find.text(teks));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

// Menekan tombol berdasarkan tooltip (misalnya ikon ubah atau hapus)
Future<void> tekanTooltip(WidgetTester tester, String tooltip) async {
  await tester.tap(find.byTooltip(tooltip).first);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

// Dari Home membuka Daftar Laporan
Future<void> bukaDaftar(WidgetTester tester) async {
  await tekan(tester, 'Semua Daftar');
  await tester.pumpAndSettle();
}

// Dari Home membuka form Lapor Barang
Future<void> bukaFormLapor(WidgetTester tester) async {
  await tekan(tester, 'Lapor Barang');
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    // Setiap pengujian mulai dari data awal
    LaporanRepository.reset();
  });

  // ---------- Pengujian data (tanpa tampilan) ----------
  test('Repository: create, read, update, delete dan id tidak dipakai ulang', () {
    expect(LaporanRepository.semua.length, 4);

    final baru = LaporanRepository.tambah(
      jenis: 'Ditemukan',
      namaBarang: 'Tumbler',
      lokasi: 'Perpustakaan',
      deskripsi: '',
    );
    expect(baru.id, 5);
    expect(LaporanRepository.semua.length, 5);

    LaporanRepository.ubah(
      5,
      namaBarang: 'Tumbler Hijau',
      lokasi: 'Perpustakaan',
      deskripsi: '',
      imagePath: '',
    );
    expect(LaporanRepository.semua.last.namaBarang, 'Tumbler Hijau');

    LaporanRepository.hapus(5);
    expect(LaporanRepository.semua.length, 4);

    final berikutnya = LaporanRepository.tambah(
      jenis: 'Hilang',
      namaBarang: 'Botol',
      lokasi: 'Lapangan',
      deskripsi: '',
    );
    expect(berikutnya.id, 6);
  });

  // ---------- BAB 6: form dan validasi ----------
  testWidgets('Login kosong menampilkan pesan error', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tekan(tester, 'Login');

    expect(find.text('Email tidak boleh kosong'), findsOneWidget);
    expect(find.text('Password tidak boleh kosong'), findsOneWidget);
    expect(find.text('Periksa kembali input email dan password'), findsOneWidget);
  });

  testWidgets('Login valid masuk ke Home', (WidgetTester tester) async {
    await loginDulu(tester);
    expect(find.text('TemuKampus - Beranda'), findsOneWidget);
  });

  testWidgets('Form lapor kosong menampilkan pesan error',
      (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaFormLapor(tester);
    await tekan(tester, 'Kirim Laporan');

    expect(find.text('Nama barang tidak boleh kosong'), findsOneWidget);
    expect(find.text('Lokasi tidak boleh kosong'), findsOneWidget);
    expect(find.text('Periksa kembali input yang belum valid'), findsOneWidget);
  });

  testWidgets('Nama terlalu pendek ditolak', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaFormLapor(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'An');
    await tester.enterText(find.byType(TextFormField).at(1), 'Kantin Gedung A');
    await tekan(tester, 'Kirim Laporan');

    expect(find.text('Nama barang minimal 3 karakter'), findsOneWidget);
    expect(find.text('Lokasi tidak boleh kosong'), findsNothing);
  });

  testWidgets('Lokasi berisi nomor telepon ditolak', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaFormLapor(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'Dompet hitam');
    await tester.enterText(find.byType(TextFormField).at(1), '081234567890');
    await tekan(tester, 'Kirim Laporan');

    expect(find.text('Lokasi jangan berisi nomor telepon'), findsOneWidget);
  });

  // ---------- BAB 7: CRUD ----------
  testWidgets('READ: data awal tampil di Home dan Daftar',
      (WidgetTester tester) async {
    await loginDulu(tester);
    expect(find.text('Smartwatch Hitam'), findsOneWidget);
    expect(find.text('Kunci Motor Honda'), findsOneWidget);
    expect(find.text('Dompet Hitam Kulit'), findsNothing);

    await bukaDaftar(tester);
    expect(find.text('Smartwatch Hitam'), findsOneWidget);
    expect(find.text('Kunci Motor Honda'), findsOneWidget);

    await tekan(tester, 'Barang Hilang');
    await tester.pumpAndSettle();
    expect(find.text('Dompet Hitam Kulit'), findsOneWidget);
    expect(find.text('Payung Biru'), findsOneWidget);
    expect(find.text('Smartwatch Hitam'), findsNothing);
  });

  testWidgets('CREATE: form valid menambah data baru',
      (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaFormLapor(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'Dompet Biru');
    await tester.enterText(find.byType(TextFormField).at(1), 'Kantin Gedung A');
    await tekan(tester, 'Kirim Laporan');
    await tester.pumpAndSettle(); // tunggu halaman form selesai tertutup

    expect(find.text('Laporan berhasil ditambahkan'), findsOneWidget);
    expect(find.text('Dompet Biru'), findsOneWidget);
    expect(LaporanRepository.semua.length, 5);
  });

  testWidgets('UPDATE: ubah laporan lewat form edit', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaDaftar(tester);

    await tekanTooltip(tester, 'Ubah laporan');
    await tester.pumpAndSettle();
    expect(find.text('Ubah Laporan'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Kunci Motor Biru');
    await tekan(tester, 'Simpan Perubahan');
    await tester.pumpAndSettle(); // tunggu halaman form selesai tertutup

    expect(find.text('Laporan berhasil diperbarui'), findsOneWidget);
    expect(find.text('Kunci Motor Biru'), findsOneWidget);
    expect(find.text('Kunci Motor Honda'), findsNothing);
  });

  testWidgets('UPDATE: tandai laporan selesai', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaDaftar(tester);

    await tekanTooltip(tester, 'Tandai selesai');

    expect(find.text('Status laporan diperbarui menjadi Selesai'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
  });

  testWidgets('UPDATE: klaim kepemilikan mengubah status menjadi Proses Klaim',
      (WidgetTester tester) async {
    await loginDulu(tester);
    await tekan(tester, 'Smartwatch Hitam');
    await tester.pumpAndSettle();
    expect(find.text('Detail Barang Temuan'), findsOneWidget);

    await tekan(tester, 'Isi Formulir Kepemilikan (Klaim)');
    await tester.pumpAndSettle();
    await tekan(tester, 'Kirim Klaim ke Penemu');
    expect(find.text('Mohon isi bukti kepemilikan'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField),
      'Ada goresan kecil di sisi kiri jam',
    );
    await tekan(tester, 'Kirim Klaim ke Penemu');
    await tester.pumpAndSettle();

    expect(find.text('Proses Klaim'), findsOneWidget);
  });

  testWidgets('DELETE: konfirmasi lalu data hilang', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaDaftar(tester);

    await tekanTooltip(tester, 'Hapus laporan');
    expect(find.text('Konfirmasi Hapus'), findsOneWidget);

    await tekan(tester, 'Hapus');

    expect(find.text('Laporan berhasil dihapus'), findsOneWidget);
    expect(find.text('Kunci Motor Honda'), findsNothing);
  });

  testWidgets('DELETE: batal tidak menghapus data', (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaDaftar(tester);

    await tekanTooltip(tester, 'Hapus laporan');
    await tekan(tester, 'Batal');

    expect(find.text('Kunci Motor Honda'), findsOneWidget);
    expect(LaporanRepository.semua.length, 4);
  });

  testWidgets('Empty state muncul ketika semua data dihapus',
      (WidgetTester tester) async {
    await loginDulu(tester);
    await bukaDaftar(tester);

    await tekanTooltip(tester, 'Hapus laporan');
    await tekan(tester, 'Hapus');
    await tekanTooltip(tester, 'Hapus laporan');
    await tekan(tester, 'Hapus');

    expect(find.text('Belum ada laporan barang Ditemukan.'), findsOneWidget);
  });

  // ---------- BAB 5: navigasi tetap berjalan ----------
  testWidgets('Navigasi: Profil bisa dibuka lalu kembali',
      (WidgetTester tester) async {
    await loginDulu(tester);

    await tester.tap(find.byTooltip('Profil Pengembang'));
    await tester.pumpAndSettle();
    expect(find.text('Nadianur Anisa'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('TemuKampus - Beranda'), findsOneWidget);
  });

  testWidgets('Navigasi: Keluar kembali ke Login', (WidgetTester tester) async {
    await loginDulu(tester);

    await tester.tap(find.byTooltip('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Login TemuKampus'), findsOneWidget);
  });
}
