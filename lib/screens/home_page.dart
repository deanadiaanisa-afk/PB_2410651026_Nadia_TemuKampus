import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../warna.dart';
import 'lapor_barang_page.dart';
import 'daftar_laporan_page.dart';
import 'detail_barang_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Laporan> _listLaporanUtama = [
    Laporan(
      id: 1,
      jenis: 'Hilang',
      namaBarang: 'Dompet Hitam Kulit',
      lokasi: 'Gedung Fasilkom - Lantai 2',
      deskripsi: 'Dompet berisi KTM, kartu ATM, dan catatan penting.',
      imagePath: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=300',
      status: 'Belum Ditemukan',
    ),
    Laporan(
      id: 2,
      jenis: 'Ditemukan',
      namaBarang: 'Smartwatch Hitam',
      lokasi: 'Area Parkir Utama Kampus',
      deskripsi: 'Ditemukan smartwatch merk tertentu dekat pos satpam.',
      imagePath: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300',
      status: 'Belum Ditemukan',
    ),
    Laporan(
      id: 3,
      jenis: 'Ditemukan',
      namaBarang: 'Kunci Motor Honda',
      lokasi: 'Kantin Gedung A',
      deskripsi: 'Kunci tertinggal di atas meja makan kantin.',
      imagePath: 'https://images.unsplash.com/photo-1582139329536-e7284fece509?w=300',
      status: 'Belum Ditemukan',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final barangDitemukan = _listLaporanUtama.where((i) => i.jenis == 'Ditemukan').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('TemuKampus - Beranda'),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Sambutan ala Jurnal
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.campaign, size: 40, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Broadcast Barang Temuan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text('Cek daftar barang terbaru atau laporkan temuanmu di kampus.', style: TextStyle(fontSize: 13, color: Colors.black87)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tombol Aksi Cepat
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Warna.biruUtama,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.add_a_photo, color: Colors.white),
                    label: const Text('Lapor Barang', style: TextStyle(color: Colors.white)),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LaporBarangPage(
                            daftarLaporan: _listLaporanUtama,
                            onTambahLaporan: (laporanBaru) {
                              setState(() {
                                _listLaporanUtama.add(laporanBaru);
                              });
                            },
                          ),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: Warna.biruUtama),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: Icon(Icons.list_alt, color: Warna.biruUtama),
                    label: Text('Semua Daftar', style: TextStyle(color: Warna.biruUtama)),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DaftarLaporanPage(
                            listLaporan: _listLaporanUtama,
                            onDelete: (id) {
                              setState(() {
                                _listLaporanUtama.removeWhere((item) => item.id == id);
                              });
                            },
                            onUpdateStatus: (id, statusBaru) {
                              setState(() {
                                final index = _listLaporanUtama.indexWhere((item) => item.id == id);
                                if (index != -1) {
                                  _listLaporanUtama[index].status = statusBaru;
                                }
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Bagian Galeri Barang Temuan (Sesuai Gambar 7 & 9 di Jurnal)
            const Text(
              'Barang Ditemukan Disekitar Kampus',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            barangDitemukan.isEmpty
                ? const Center(child: Text('Belum ada barang ditemukan.'))
                : GridView.builder(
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
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailBarangPage(laporan: item),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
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
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                  child: Image.network(
                                    item.imagePath,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: Colors.grey.shade300,
                                      child: const Icon(Icons.image, size: 50),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.namaBarang,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.lokasi,
                                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade50,
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(color: Colors.green.shade200),
                                      ),
                                      child: const Text(
                                        'Klik jika benar barang anda',
                                        style: TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.bold),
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