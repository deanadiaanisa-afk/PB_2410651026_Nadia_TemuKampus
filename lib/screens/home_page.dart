import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../pages/api_task_page.dart';
import '../warna.dart';
import '../widgets/empty_state.dart';
import '../widgets/foto_barang.dart';
import 'daftar_laporan_page.dart';
import 'detail_barang_page.dart';
import 'lapor_barang_page.dart';
import 'login_page.dart';
import 'pencocokan_page.dart'; // <-- Import halaman pencocokan
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Membuka screen lain, lalu menyegarkan Home setelah kembali
  // karena data di repository mungkin sudah berubah
  Future<void> _buka(Widget halaman) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => halaman),
    );
    if (mounted) {
      setState(() {});
    }
  }

  void _keluar() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final barangDitemukan = LaporanRepository.berdasarkanJenis('Ditemukan');
    final semuaLaporan = LaporanRepository.semua;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TemuKampus - Beranda'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profil Pengembang',
            onPressed: () => _buka(const ProfilPage()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Keluar',
            onPressed: _keluar,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Warna.kartuInfo,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.campaign, size: 40, color: Warna.biruUtama),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Broadcast Barang Temuan',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Cek daftar barang terbaru atau laporkan temuanmu di kampus.',
                          style: TextStyle(fontSize: 14, color: Warna.teks),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tombol Navigasi Menu Utama (Termasuk Tombol Pencocokan)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.add_a_photo),
                    label: const Text('Lapor'),
                    onPressed: () => _buka(const LaporBarangPage()),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.list_alt),
                    label: const Text('Semua'),
                    onPressed: () => _buka(const DaftarLaporanPage()),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: Colors.green),
                    icon: const Icon(Icons.rule_folder),
                    label: const Text('Cek Cocok'),
                    onPressed: () => _buka(PencocokanPage(laporanList: semuaLaporan)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Tombol Fitur Baru Milestone v1.1 (REST API / JSON)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.cloud_download),
                label: const Text('Data API v1.1'),
                onPressed: () => _buka(const ApiTaskPage()),
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Barang Ditemukan Disekitar Kampus',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (barangDitemukan.isEmpty)
              const EmptyState(
                pesan: 'Belum ada barang ditemukan.',
                ikon: Icons.search_off,
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: barangDitemukan.length,
                itemBuilder: (context, index) {
                  final item = barangDitemukan[index];
                  return InkWell(
                    onTap: () => _buka(DetailBarangPage(laporan: item)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.25),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: FotoBarang(
                                path: item.imagePath,
                                width: double.infinity,
                                iconSize: 48,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.namaBarang,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.lokasi,
                                  style: const TextStyle(
                                    color: Warna.teksSekunder,
                                    fontSize: 12,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Klik jika benar barang anda',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Warna.selesaiTeks,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}