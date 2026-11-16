import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import '../warna.dart';
import '../widgets/foto_barang.dart';
import '../widgets/status_chip.dart';

class DetailBarangPage extends StatefulWidget {
  final Laporan laporan;

  const DetailBarangPage({super.key, required this.laporan});

  @override
  State<DetailBarangPage> createState() => _DetailBarangPageState();
}

class _DetailBarangPageState extends State<DetailBarangPage> {
  final GlobalKey<FormState> _formKlaimKey = GlobalKey<FormState>();
  final TextEditingController _buktiController = TextEditingController();

  @override
  void dispose() {
    _buktiController.dispose();
    super.dispose();
  }

  String? _validasiBukti(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Mohon isi bukti kepemilikan';
    }
    if (teks.length < 10) {
      return 'Bukti kepemilikan minimal 10 karakter';
    }
    return null;
  }

  // UPDATE: mengirim klaim mengubah status laporan menjadi Proses Klaim
  void _kirimKlaim(BuildContext sheetContext) {
    final isValid = _formKlaimKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    LaporanRepository.ubahStatus(widget.laporan.id, 'Proses Klaim');
    Navigator.pop(sheetContext);
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Formulir kepemilikan berhasil dikirim ke penemu'),
        ),
      );
    }
  }

  void _tampilkanFormulirKlaim() {
    _buktiController.clear();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
        ),
        child: Form(
          key: _formKlaimKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Formulir Kepemilikan Barang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Deskripsikan ciri khusus barang Anda untuk verifikasi kepemilikan oleh penemu.',
                style: TextStyle(fontSize: 13, color: Warna.teksSekunder),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _buktiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Bukti Kepemilikan',
                  border: OutlineInputBorder(),
                ),
                validator: _validasiBukti,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _kirimKlaim(sheetContext),
                child: const Text('Kirim Klaim ke Penemu'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bagianAksi(Laporan laporan) {
    if (laporan.jenis == 'Ditemukan' && laporan.status == 'Belum Ditemukan') {
      return ElevatedButton.icon(
        icon: const Icon(Icons.assignment),
        label: const Text('Isi Formulir Kepemilikan (Klaim)'),
        onPressed: _tampilkanFormulirKlaim,
      );
    }
    if (laporan.status == 'Proses Klaim') {
      return const Text(
        'Klaim sedang diproses oleh penemu.',
        style: TextStyle(color: Warna.prosesTeks, fontWeight: FontWeight.bold),
      );
    }
    if (laporan.status == 'Selesai') {
      return const Text(
        'Laporan ini sudah selesai.',
        style: TextStyle(color: Warna.selesaiTeks, fontWeight: FontWeight.bold),
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final laporan = widget.laporan;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          laporan.jenis == 'Ditemukan'
              ? 'Detail Barang Temuan'
              : 'Detail Barang Hilang',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FotoBarang(
                path: laporan.imagePath,
                width: double.infinity,
                height: 220,
                iconSize: 80,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    laporan.namaBarang,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 8),
                StatusChip(status: laporan.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18, color: Warna.teksSekunder),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Lokasi: ${laporan.lokasi}',
                    style: const TextStyle(color: Warna.teksSekunder, fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.category, size: 18, color: Warna.teksSekunder),
                const SizedBox(width: 6),
                Text(
                  'Kategori: ${laporan.jenis}',
                  style: const TextStyle(color: Warna.teksSekunder, fontSize: 14),
                ),
              ],
            ),
            const Divider(height: 30),
            const Text(
              'Deskripsi Detail',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              laporan.deskripsi.isEmpty
                  ? 'Tidak ada deskripsi tambahan.'
                  : laporan.deskripsi,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 32),
            _bagianAksi(laporan),
          ],
        ),
      ),
    );
  }
}
