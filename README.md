<p align="center">
  <img src="assets/logo_ubar_horizontal.png" alt="Logo UBAR, Universitas Bandung After Rain" width="320" height="112">
</p>

<h1 align="center">SIAKAD Mobile UBAR</h1>

<p align="center">
  <img alt="Platform Android" src="https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white">
  <img alt="Language Dart" src="https://img.shields.io/badge/Language-Dart-0175C2?logo=dart&logoColor=white">
  <img alt="Framework Flutter 3.47" src="https://img.shields.io/badge/Framework-Flutter%203.47-02569B?logo=flutter&logoColor=white">
  <img alt="Backend Supabase" src="https://img.shields.io/badge/Backend-Supabase-3FCF8E?logo=supabase&logoColor=white">
  <img alt="State Provider" src="https://img.shields.io/badge/State-Provider-1F5FAE">
  <a href="LICENSE"><img alt="License MIT" src="https://img.shields.io/badge/License-MIT-D22128"></a>
</p>

Aplikasi Sistem Informasi Akademik (SIAKAD) berbasis Flutter untuk UAS Pemrograman Mobile II. Aplikasinya memakai kampus fiktif, Universitas Bandung After Rain (UBAR). Admin mengelola data akademik, mahasiswa mengisi KRS, dan dosen memberi nilai dalam satu alur yang saling terhubung. Backend memakai Supabase (PostgreSQL, Auth, Row Level Security).

Dokumen kebutuhan lengkap: [docs/PRD_SIAKAD_Flutter.md](docs/PRD_SIAKAD_Flutter.md).

## Anggota

| Nama | NPM | Peran |
| --- | --- | --- |
| Hilvan Yadhisnata | 24552011163 | Ketua & Arsitek Aplikasi |
| Adrian Zidan | _diisi_ | _belum dibagi_ |
| Hafizul | _diisi_ | _belum dibagi_ |
| Radhitias | _diisi_ | _belum dibagi_ |

## Akun Uji

| Peran | Username | Password |
| --- | --- | --- |
| Mahasiswa | 2455201001 | demo123 |
| Dosen | 0401018901 | demo123 |
| Admin | admin | demo123 |

## Konversi Nilai

Nilai akhir: NA = 0,1 × Kehadiran + 0,2 × Tugas + 0,3 × UTS + 0,4 × UAS.

| Huruf | Nilai akhir |
| --- | --- |
| A | ≥ 85 |
| B | 70 – 84 |
| C | 55 – 69 |
| D | 40 – 54 |
| E | < 40 |

## Screenshot

_Minimal 2 screenshot ditambahkan di `docs/screenshots/` setelah fitur selesai._

## Cara Menjalankan

1. Clone dan pasang dependensi:
   ```bash
   git clone https://github.com/HilvanYadhisnata/siakad-mobile-ubar.git
   cd siakad-mobile-ubar
   flutter pub get
   ```
2. Siapkan Supabase:
   - Jalankan `supabase/migrations/*.sql` berurutan di Supabase SQL Editor.
   - Buat akun demo sesuai petunjuk di `supabase/seed.sql`, lalu jalankan file itu.
3. Salin `env.example.json` menjadi `env.json`, lalu isi Project URL dan publishable key (atau anon public key) dari Project Settings > API Keys. File `env.json` tidak ikut di-commit. Jangan pernah memakai `service_role` key di aplikasi.
4. Jalankan aplikasi:
   ```bash
   flutter run --dart-define-from-file=env.json
   ```
5. Build APK:
   ```bash
   flutter build apk --release --dart-define-from-file=env.json
   ```

## Lisensi

Kode proyek ini memakai [lisensi MIT](LICENSE).
