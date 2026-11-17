import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import '../warna.dart';
import '../widgets/empty_state.dart';
import '../widgets/foto_barang.dart';
import '../widgets/status_chip.dart';
import 'detail_barang_page.dart';
import 'lapor_barang_page.dart';

class DaftarLaporanPage extends StatefulWidget {
  const DaftarLaporanPage({super.key});

  @override
  State<DaftarLaporanPage> createState() => _DaftarLaporanPageState();
}

class _DaftarLaporanPageState extends State<DaftarLaporanPage> {
  String _filterJenis = 'Ditemukan';

  // Membuka screen lain, lalu menyegarkan daftar setelah kembali
  Future<void> _buka(Widget halaman) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => halaman),
    );
    if (mounted) {
      setState(() {});
    }
  }

  void _tampilkanPesan(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  // UPDATE: menandai laporan selesai
  void _tandaiSelesai(Laporan laporan) {
    LaporanRepository.ubahStatus(laporan.id, 'Selesai');
    setState(() {});
    _tampilkanPesan('Status laporan diperbarui menjadi Selesai');
  }

  // DELETE: dialog konfirmasi sebelum menghapus
  void _konfirmasiHapus(Laporan laporan) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text(
            'Apakah Anda yakin ingin menghapus laporan "${laporan.namaBarang}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                _hapus(laporan);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  void _hapus(Laporan laporan) {
    LaporanRepository.hapus(laporan.id);
    setState(() {});
    _tampilkanPesan('Laporan berhasil dihapus');
  }

  @override
  Widget build(BuildContext context) {
    // READ: ambil data sesuai filter
    final daftar = LaporanRepository.berdasarkanJenis(_filterJenis);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Laporan TemuKampus'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _buka(LaporBarangPage(jenisAwal: _filterJenis)),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Laporan'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: Warna.abuBackground,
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
            child: daftar.isEmpty
                ? EmptyState(
                    pesan: 'Belum ada laporan barang $_filterJenis.',
                    ikon: Icons.inbox_outlined,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final item = daftar[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              onTap: () => _buka(DetailBarangPage(laporan: item)),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: FotoBarang(
                                  path: item.imagePath,
                                  width: 56,
                                  height: 56,
                                ),
                              ),
                              title: Text(
                                item.namaBarang,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Lokasi: ${item.lokasi}'),
                                  const SizedBox(height: 4),
                                  StatusChip(status: item.status),
                                ],
                              ),
                              isThreeLine: true,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8, bottom: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined),
                                    color: Warna.biruUtama,
                                    tooltip: 'Ubah laporan',
                                    onPressed: () =>
                                        _buka(LaporBarangPage(laporanDiubah: item)),
                                  ),
                                  if (item.status != 'Selesai')
                                    IconButton(
                                      icon: const Icon(Icons.check_circle_outline),
                                      color: Warna.ditemukan,
                                      tooltip: 'Tandai selesai',
                                      onPressed: () => _tandaiSelesai(item),
                                    ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    color: Warna.hilang,
                                    tooltip: 'Hapus laporan',
                                    onPressed: () => _konfirmasiHapus(item),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
