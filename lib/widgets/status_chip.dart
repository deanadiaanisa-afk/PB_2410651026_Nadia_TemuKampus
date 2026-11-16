import 'package:flutter/material.dart';

import '../warna.dart';

// Label status laporan. Status ditulis sebagai teks, bukan hanya warna.
class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color teks = Warna.belumTeks;
    Color latar = Warna.belumLatar;
    if (status == 'Proses Klaim') {
      teks = Warna.prosesTeks;
      latar = Warna.prosesLatar;
    } else if (status == 'Selesai') {
      teks = Warna.selesaiTeks;
      latar = Warna.selesaiLatar;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: teks),
      ),
      child: Text(
        status,
        style: TextStyle(color: teks, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}