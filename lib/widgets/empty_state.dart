import 'package:flutter/material.dart';

import '../warna.dart';

// Tampilan ketika data kosong
class EmptyState extends StatelessWidget {
  final String pesan;
  final IconData ikon;

  const EmptyState({
    super.key,
    required this.pesan,
    this.ikon = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 56, color: Warna.teksSekunder),
            const SizedBox(height: 12),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Warna.teksSekunder, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}