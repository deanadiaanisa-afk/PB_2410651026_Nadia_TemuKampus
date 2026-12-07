## [v1.1] - API/Data Extension
   ### Added
   - Integrasi pengambilan data asinkron menggunakan package `http` dari endpoint REST API publik.
   - Model data Dart `TaskItem` dengan factory `fromJson` yang mendukung format API maupun Local JSON.
   - Service class `TaskApiService` dengan batas waktu (timeout) 10 detik.
   - Halaman `ApiTaskPage` dengan `FutureBuilder` untuk menangani loading, error (+ tombol Coba Lagi), empty, dan data state.
   - Dokumentasi `README.md`, `CHANGELOG.md`, dan `AI_USAGE.md`.