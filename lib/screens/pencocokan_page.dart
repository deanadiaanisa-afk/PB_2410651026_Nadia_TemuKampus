import 'package:flutter/material.dart';
import 'package:project_pb/models/laporan.dart';

class PencocokanPage extends StatelessWidget {
  final List<Laporan> laporanList;

  const PencocokanPage({super.key, required this.laporanList});

  // Menggunakan List dinamis agar aman dari error parser tanda kurung sudut (< >)
  List _cariKecocokan(List allItems) {
    List hilangList = allItems.where((e) => e.jenis.toLowerCase() == 'hilang').toList();
    List temuList = allItems.where((e) => e.jenis.toLowerCase() == 'ditemukan').toList();
    
    List hasilPencocokan = [];

    for (var hilang in hilangList) {
      for (var temu in temuList) {
        if (temu.namaBarang.toLowerCase().contains(hilang.namaBarang.toLowerCase()) ||
            hilang.namaBarang.toLowerCase().contains(temu.namaBarang.toLowerCase())) {
          hasilPencocokan.add({'hilang': hilang, 'temu': temu});
        }
      }
    }
    return hasilPencocokan;
  }

  @override
  Widget build(BuildContext context) {
    final List daftarCocok = _cariKecocokan(laporanList);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Potensi Cocok (Pencocokan Barang)'),
      ),
      body: daftarCocok.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'Belum ada potensi kecocokan',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
              ),
            )
          : ListView.builder(
              itemCount: daftarCocok.length,
              itemBuilder: (context, index) {
                final match = daftarCocok[index] as Map<String, Laporan>;
                final hilang = match['hilang']!;
                final temu = match['temu']!;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Potensi Kecocokan Ditemukan!',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                            fontSize: 15,
                          ),
                        ),
                        const Divider(),
                        Text('🔴 Barang Hilang: ${hilang.namaBarang}'),
                        Text('   Lokasi Hilang: ${hilang.lokasi}'),
                        const SizedBox(height: 6),
                        Text('🟢 Barang Ditemukan: ${temu.namaBarang}'),
                        Text('   Lokasi Ditemukan: ${temu.lokasi}'),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}