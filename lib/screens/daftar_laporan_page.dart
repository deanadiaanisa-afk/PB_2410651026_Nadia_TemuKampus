import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../warna.dart';
import 'detail_barang_page.dart'; // Import halaman detail yang baru dibuat

class DaftarLaporanPage extends StatefulWidget {
  final List<Laporan> listLaporan;
  final Function(int) onDelete;
  final Function(int, String) onUpdateStatus;

  const DaftarLaporanPage({
    super.key,
    required this.listLaporan,
    required this.onDelete,
    required this.onUpdateStatus,
  });

  @override
  State<DaftarLaporanPage> createState() => _DaftarLaporanPageState();
}

class _DaftarLaporanPageState extends State<DaftarLaporanPage> {
  String _filterJenis = 'Ditemukan';

  @override
  Widget build(BuildContext context) {
    final filteredList = widget.listLaporan.where((item) => item.jenis == _filterJenis).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Laporan TemuKampus'),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey.shade200,
            child: Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Barang Ditemukan')),
                    selected: _filterJenis == 'Ditemukan',
                    onSelected: (selected) {
                      if (selected) setState(() => _filterJenis = 'Ditemukan');
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Barang Hilang')),
                    selected: _filterJenis == 'Hilang',
                    onSelected: (selected) {
                      if (selected) setState(() => _filterJenis = 'Hilang');
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredList.isEmpty
                ? Center(
                    child: Text('Belum ada laporan barang $_filterJenis.'),
                  )
                : ListView.builder(
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final item = filteredList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          // Bagian inilah yang dimaksud: Ketika item diklik, buka halaman DetailBarangPage
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailBarangPage(laporan: item),
                              ),
                            );
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.imagePath,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(Icons.inventory_2, size: 40),
                            ),
                          ),
                          title: Text(item.namaBarang, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Lokasi: ${item.lokasi}\nStatus: ${item.status}'),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check_circle_outline, color: Colors.green),
                                tooltip: 'Tandai Selesai/Cocok',
                                onPressed: () {
                                  widget.onUpdateStatus(item.id, 'Selesai');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Status laporan diperbarui jadi Selesai!')),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  widget.onDelete(item.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Laporan berhasil dihapus.')),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}