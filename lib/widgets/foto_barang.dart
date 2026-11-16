import 'package:flutter/material.dart';

// Menampilkan foto barang. Jika foto kosong atau gagal dimuat,
// tampil ikon pengganti supaya aplikasi tidak error.
class FotoBarang extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final double iconSize;

  const FotoBarang({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.iconSize = 32,
  });

  Widget _pengganti() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: Icon(
        Icons.inventory_2_outlined,
        size: iconSize,
        color: Colors.grey.shade700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) {
      return _pengganti();
    }
    return Image.network(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _pengganti(),
    );
  }
}
