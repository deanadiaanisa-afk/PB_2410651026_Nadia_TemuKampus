import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import '../warna.dart';
import '../widgets/empty_state.dart';
import '../widgets/foto_barang.dart';

// Form untuk menambah laporan baru (CREATE) atau mengubah laporan (UPDATE).
// Jika laporanDiubah diisi, form berjalan dalam mode ubah.
class LaporBarangPage extends StatefulWidget {
  final Laporan? laporanDiubah;
  final String jenisAwal;

  const LaporBarangPage({
    super.key,
    this.laporanDiubah,
    this.jenisAwal = 'Ditemukan',
  });

  @override
  State<LaporBarangPage> createState() => _LaporBarangPageState();
}

class _LaporBarangPageState extends State<LaporBarangPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();

  String _jenisLaporan = 'Ditemukan';
  String _imagePath = '';
  Laporan? _selectedBarangHilang;

  bool get _modeUbah => widget.laporanDiubah != null;

  @override
  void initState() {
    super.initState();
    final awal = widget.laporanDiubah;
    if (awal != null) {
      _jenisLaporan = awal.jenis;
      _namaController.text = awal.namaBarang;
      _lokasiController.text = awal.lokasi;
      _deskripsiController.text = awal.deskripsi;
      _imagePath = awal.imagePath;
    } else {
      _jenisLaporan = widget.jenisAwal;
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  int _jumlahAngka(String teks) {
    return teks.replaceAll(RegExp(r'[^0-9]'), '').length;
  }

  // Aturan validasi nama barang: wajib diisi dan minimal 3 karakter
  String? _validasiNama(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nama barang tidak boleh kosong';
    }
    if (teks.length < 3) {
      return 'Nama barang minimal 3 karakter';
    }
    return null;
  }

  // Aturan validasi lokasi: wajib diisi, minimal 3 karakter,
  // dan tidak boleh berisi nomor telepon (menjaga privasi)
  String? _validasiLokasi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Lokasi tidak boleh kosong';
    }
    if (teks.length < 3) {
      return 'Lokasi minimal 3 karakter';
    }
    if (_jumlahAngka(teks) >= 8) {
      return 'Lokasi jangan berisi nomor telepon';
    }
    return null;
  }

  // Deskripsi boleh kosong, tetapi maksimal 200 karakter dan tanpa nomor telepon
  String? _validasiDeskripsi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.length > 200) {
      return 'Deskripsi maksimal 200 karakter';
    }
    if (_jumlahAngka(teks) >= 8) {
      return 'Deskripsi jangan berisi nomor telepon';
    }
    return null;
  }

  void _tampilkanPesan(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  // Simulasi pengambilan foto: memakai foto contoh, belum memakai kamera sungguhan
  void _ambilFoto() {
    setState(() {
      _imagePath =
          'https://images.unsplash.com/photo-1584438784894-089d6a62b8fa?w=300';
    });
    _tampilkanPesan('Foto contoh dipilih (simulasi kamera)');
  }

  void _pilihBarangHilangModal() {
    // READ: laporan barang hilang yang belum ditemukan
    final barangHilangList = LaporanRepository.berdasarkanJenis('Hilang')
        .where((item) => item.status == 'Belum Ditemukan')
        .toList();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        return Container(
          height: MediaQuery.of(sheetContext).size.height * 0.7,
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
                style: TextStyle(fontSize: 13, color: Warna.teksSekunder),
              ),
              const Divider(),
              Expanded(
                child: barangHilangList.isEmpty
                    ? const EmptyState(
                        pesan: 'Belum ada laporan barang hilang.',
                        ikon: Icons.search_off,
                      )
                    : ListView.builder(
                        itemCount: barangHilangList.length,
                        itemBuilder: (context, index) {
                          final item = barangHilangList[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: FotoBarang(
                                  path: item.imagePath,
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                              title: Text(
                                item.namaBarang,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                'Lokasi Hilang: ${item.lokasi}\n${item.deskripsi}',
                              ),
                              isThreeLine: true,
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(72, 40),
                                ),
                                onPressed: () {
                                  setState(() {
                                    _selectedBarangHilang = item;
                                    _namaController.text = item.namaBarang;
                                    _deskripsiController.text =
                                        'Ditemukan barang yang cocok dengan laporan #${item.id}';
                                    _imagePath = item.imagePath;
                                  });
                                  Navigator.pop(sheetContext);
                                },
                                child: const Text('Pilih'),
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
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      _tampilkanPesan('Periksa kembali input yang belum valid');
      return;
    }

    final nama = _namaController.text.trim();
    final lokasi = _lokasiController.text.trim();
    final deskripsi = _deskripsiController.text.trim();

    String pesan;
    final lama = widget.laporanDiubah;
    if (lama != null) {
      // UPDATE: simpan perubahan
      LaporanRepository.ubah(
        lama.id,
        namaBarang: nama,
        lokasi: lokasi,
        deskripsi: deskripsi,
        imagePath: _imagePath,
      );
      pesan = 'Laporan berhasil diperbarui';
    } else {
      // CREATE: tambah laporan baru
      LaporanRepository.tambah(
        jenis: _jenisLaporan,
        namaBarang: nama,
        lokasi: lokasi,
        deskripsi: deskripsi,
        imagePath: _imagePath,
        referensiBarangHilangId: _selectedBarangHilang?.id,
      );
      // Laporan hilang yang cocok masuk tahap klaim
      final cocok = _selectedBarangHilang;
      if (cocok != null) {
        LaporanRepository.ubahStatus(cocok.id, 'Proses Klaim');
      }
      pesan = 'Laporan berhasil ditambahkan';
    }

    _tampilkanPesan(pesan);
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeUbah ? 'Ubah Laporan' : 'Lapor Barang'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Jenis Laporan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (_modeUbah)
                Chip(label: Text('Jenis: $_jenisLaporan'))
              else
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment<String>(
                      value: 'Ditemukan',
                      label: Text('Ditemukan'),
                      icon: Icon(Icons.inventory_2_outlined),
                    ),
                    ButtonSegment<String>(
                      value: 'Hilang',
                      label: Text('Hilang'),
                      icon: Icon(Icons.search_off),
                    ),
                  ],
                  selected: {_jenisLaporan},
                  onSelectionChanged: (pilihan) {
                    setState(() {
                      _jenisLaporan = pilihan.first;
                    });
                  },
                ),
              const SizedBox(height: 16),
              if (!_modeUbah && _jenisLaporan == 'Ditemukan') ...[
                Card(
                  color: Warna.kartuInfo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Menemukan barang milik orang lain?',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Cocokkan dengan laporan barang hilang yang sudah ada.',
                          style: TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: _pilihBarangHilangModal,
                          icon: const Icon(Icons.search),
                          label: Text(
                            _selectedBarangHilang == null
                                ? 'Cocokkan dengan Laporan Hilang'
                                : 'Terpilih: ${_selectedBarangHilang!.namaBarang}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              const Text(
                'Foto Barang (Kamera)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade600),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 44),
                      ),
                      onPressed: _ambilFoto,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Buka Kamera'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _imagePath.isEmpty ? 'Belum ada foto' : 'Foto terlampir',
                        style: TextStyle(
                          color: _imagePath.isEmpty
                              ? Warna.teksSekunder
                              : Warna.selesaiTeks,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (_imagePath.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: FotoBarang(path: _imagePath, width: 48, height: 48),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Barang',
                  hintText: 'Contoh: Dompet hitam',
                  border: OutlineInputBorder(),
                ),
                validator: _validasiNama,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _lokasiController,
                decoration: const InputDecoration(
                  labelText: 'Lokasi Penemuan / Kehilangan',
                  hintText: 'Contoh: Kantin Gedung A',
                  helperText: 'Jangan isi alamat pribadi atau nomor telepon.',
                  border: OutlineInputBorder(),
                ),
                validator: _validasiLokasi,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Detail (opsional)',
                  border: OutlineInputBorder(),
                ),
                validator: _validasiDeskripsi,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _simpanLaporan,
                child: Text(_modeUbah ? 'Simpan Perubahan' : 'Kirim Laporan'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
