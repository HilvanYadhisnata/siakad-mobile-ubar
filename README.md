# SIAKAD Mobile UBAR

Aplikasi Sistem Informasi Akademik (SIAKAD) berbasis Flutter untuk UAS Pemrograman Mobile II, Universitas Bandung After Rain. Aplikasinya memakai kampus fiktif, Universitas Bandung After Rain (UBAR), supaya tidak memakai nama dan logo kampus asli. Admin mengelola data akademik, mahasiswa mengisi KRS, dan dosen memberi nilai dalam satu alur yang saling terhubung. Backend memakai Supabase (PostgreSQL, Auth, Row Level Security).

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
