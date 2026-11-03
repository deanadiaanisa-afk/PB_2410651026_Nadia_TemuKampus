import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../warna.dart';

class DetailBarangPage extends StatelessWidget {
  final Laporan laporan;

  const DetailBarangPage({super.key, required this.laporan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Barang Temuan'),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  laporan.imagePath,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: Colors.grey,
                    child: const Icon(Icons.inventory_2, size: 80, color: Colors.white),
                  ),
                ),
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
                Chip(
                  label: Text(laporan.status),
                  backgroundColor: laporan.status == 'Selesai' ? Colors.green.shade100 : Colors.orange.shade100,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18, color: Colors.grey),
                const SizedBox(width: 6),
                Text('Lokasi: ${laporan.lokasi}', style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.category, size: 18, color: Colors.grey),
                const SizedBox(width: 6),
                Text('Kategori: ${laporan.jenis}', style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
            const Divider(height: 30),
            const Text('Deskripsi Detail', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            Text(
              laporan.deskripsi.isEmpty ? 'Tidak ada deskripsi tambahan.' : laporan.deskripsi,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 40),
            
            // Tombol Hubungi / Isi Formulir Kepemilikan (Sesuai Gambar 8)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Warna.biruUtama,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.assignment, color: Colors.white),
                label: const Text('Isi Formulir Kepemilikan (Klaim)', style: TextStyle(color: Colors.white, fontSize: 16)),
                onPressed: () {
                  _tampilkanFormulirKlaim(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _tampilkanFormulirKlaim(BuildContext context) {
    final _formKlaimKey = GlobalKey<FormState>();
    final _deskripsiKlaimController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Form(
          key: _formKlaimKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Formulir Kepemilikan Barang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Deskripsikan ciri khusus barang Anda untuk verifikasi kepemilikan oleh penemu:', style: TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiKlaimController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Bukti Kepemilikan',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Mohon isi bukti kepemilikan' : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Warna.biruUtama),
                  onPressed: () {
                    if (_formKlaimKey.currentState!.validate()) {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Formulir kepemilikan berhasil dikirim ke penemu!')),
                      );
                    }
                  },
                  child: const Text('Kirim Klaim ke Penemu', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}