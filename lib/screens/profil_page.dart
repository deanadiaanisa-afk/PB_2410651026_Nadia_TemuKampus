import 'package:flutter/material.dart';
import '../warna.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pengembang'),
        backgroundColor: Warna.biruUtama,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: Colors.blue,
                child: Text(
                  'NA',
                  style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Nadianur Anisa',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const Center(
              child: Text(
                'NIM: 2410651026 | Kelas B',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 24),
            
            // Kartu Informasi Akun
            Card(
              color: Colors.blue.shade50,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Informasi Akademik', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 8),
                    Text('Program Studi: Informatika Engineering'),
                    Text('Universitas: Universitas Jember'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Kartu Privasi / Keamanan Data
            Card(
              color: Colors.green.shade50,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Keamanan & Privasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 8),
                    Text('Aplikasi ini menggunakan mock data lokal yang aman dan tidak menyimpan data sensitif pribadi secara eksternal.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}