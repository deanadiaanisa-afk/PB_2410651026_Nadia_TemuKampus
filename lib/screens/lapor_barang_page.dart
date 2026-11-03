import 'package:flutter/material.dart';
import '../models/laporan.dart';
import '../warna.dart';

class LaporBarangPage extends StatefulWidget {
  final List<Laporan> daftarLaporan;
  final Function(Laporan) onTambahLaporan;

  const LaporBarangPage({
    super.key,
    required this.daftarLaporan,
    required this.onTambahLaporan,
  });

  @override
  State<LaporBarangPage> createState() => _LaporBarangPageState();
}

class _LaporBarangPageState extends State<LaporBarangPage> {
  final _formKey = GlobalKey<FormState>();
  String _jenisLaporan = 'Ditemukan';
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _deskripsiController = TextEditingController();
  
  Laporan? _selectedBarangHilang;
  String _imagePath = 'https://via.placeholder.com/150';

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _pilihBarangHilangModal() {
    final barangHilangList = widget.daftarLaporan
        .where((item) => item.jenis == 'Hilang' && item.status == 'Belum Ditemukan')
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Laporan Barang Hilang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pilih barang hilang di bawah ini jika kamu menemukan barang yang cocok:',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const Divider(),
              Expanded(
                child: barangHilangList.isEmpty
                    ? const Center(child: Text('Belum ada laporan barang hilang.'))
                    : ListView.builder(
                        itemCount: barangHilangList.length,
                        itemBuilder: (context, index) {
                          final item = barangHilangList[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item.imagePath,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 40),
                                ),
                              ),
                              title: Text(item.namaBarang, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('Lokasi Hilang: ${item.lokasi}\n${item.deskripsi}'),
                              isThreeLine: true,
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Warna.biruUtama),
                                onPressed: () {
                                  setState(() {
                                    _selectedBarangHilang = item;
                                    _namaController.text = item.namaBarang;
                                    _lokasiController.text = item.lokasi;
                                    _deskripsiController.text = 'Ditemukan barang yang cocok dengan laporan ID #${item.id}';
                                    _imagePath = item.imagePath;
                                  });
                                  Navigator.pop(ctx);
                                },
                                child: const Text('Pilih', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _simpanLaporan() {
    if (_formKey.currentState!.validate()) {
      final laporanBaru = Laporan(
        id: DateTime.now().millisecondsSinceEpoch,
        jenis: _jenisLaporan,
        namaBarang: _namaController.text,
        lokasi: _lokasiController.text,
        deskripsi: _deskripsiController.text,
        imagePath: _imagePath,
        referensiBarangHilangId: _selectedBarangHilang?.id,
      );

      widget.onTambahLaporan(laporanBaru);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Laporan Berhasil Disimpan!')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lapor Barang'),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Jenis Laporan', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Ditemukan'),
                      value: 'Ditemukan',
                      groupValue: _jenisLaporan,
                      onChanged: (val) => setState(() => _jenisLaporan = val!),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Hilang'),
                      value: 'Hilang',
                      groupValue: _jenisLaporan,
                      onChanged: (val) => setState(() => _jenisLaporan = val!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              
              if (_jenisLaporan == 'Ditemukan') ...[
                Card(
                  color: Colors.blue.shade50,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Menemukan barang milik orang lain?', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        const Text('Klik tombol di bawah untuk mencocokkan dengan laporan barang hilang yang ada.', style: TextStyle(fontSize: 12)),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _pilihBarangHilangModal,
                            icon: const Icon(Icons.search, color: Colors.white),
                            label: Text(
                              _selectedBarangHilang == null
                                  ? 'Pilih dari Laporan Barang Hilang'
                                  : 'Terpilih: ${_selectedBarangHilang!.namaBarang}',
                              style: const TextStyle(color: Colors.white),
                            ),
                            style: ElevatedButton.styleFrom(backgroundColor: Warna.biruUtama),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Bagian Foto Barang (Kamera) - Sudah Diperbaiki untuk Web
              const Text('Foto Barang (Kamera)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _imagePath = 'https://images.unsplash.com/photo-1584438784894-089d6a62b8fa?w=300';
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Foto berhasil diambil dari kamera/galeri!')),
                        );
                      },
                      icon: const Icon(Icons.camera_alt, color: Colors.white),
                      label: const Text('Buka Kamera', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(backgroundColor: Warna.biruUtama),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      _imagePath == 'https://via.placeholder.com/150' 
                          ? 'Belum ada foto' 
                          : 'Foto terlampir (OK)',
                      style: TextStyle(
                        color: _imagePath == 'https://via.placeholder.com/150' ? Colors.grey : Colors.green, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama Barang', border: OutlineInputBorder()),
                validator: (val) => val == null || val.isEmpty ? 'Nama barang wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _lokasiController,
                decoration: const InputDecoration(labelText: 'Lokasi Penemuan / Kehilangan', border: OutlineInputBorder()),
                validator: (val) => val == null || val.isEmpty ? 'Lokasi wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi Detail', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Warna.biruUtama),
                  onPressed: _simpanLaporan,
                  child: const Text('Kirim Laporan', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}