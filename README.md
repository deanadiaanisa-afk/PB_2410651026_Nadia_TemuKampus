## Milestone v1.1 — API/Data Extension
   - **Nama / NIM**: [Nadianur Anisa]
   - **Sumber Data**: REST API Publik (`https://jsonplaceholder.typicode.com/todos`) & cadangan Local JSON (`assets/data/tasks.json`)
   - **Struktur JSON**: `id` (int), `title` (String), `completed` (bool) / `description` (String)
   - **State Handling**:
     - *Loading State*: Menampilkan `CircularProgressIndicator` saat `ConnectionState.waiting`.
     - *Error State*: Menampilkan pesan kegagalan koneksi/timeout beserta tombol **Coba Lagi**.
     - *Empty State*: Menampilkan pesan "Belum ada data tersedia" apabila list kosong.
   - **Cara Menjalankan**:
     1. `flutter pub get`
     2. `flutter run -d chrome`
   - **Rencana BAB 9**: Menambahkan modul Login, validasi input, dan keamanan dasar (v1.2).