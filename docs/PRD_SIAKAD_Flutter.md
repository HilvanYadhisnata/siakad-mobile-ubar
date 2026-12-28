# PRD Aplikasi SIAKAD Mobile (Flutter)

UAS Pemrograman Mobile II · Universitas Bandung After Rain · Desember 2026

## Daftar Isi

1. [Informasi Dokumen](#1-informasi-dokumen)
2. [Ringkasan dan Tujuan Produk](#2-ringkasan-dan-tujuan-produk)
3. [Ruang Lingkup](#3-ruang-lingkup)
4. [Peran Pengguna dan Persona](#4-peran-pengguna-dan-persona)
5. [Kebutuhan Fungsional](#5-kebutuhan-fungsional)
6. [User Stories dan Acceptance Criteria](#6-user-stories-dan-acceptance-criteria)
7. [Kebutuhan Non-Fungsional](#7-kebutuhan-non-fungsional)
8. [Arsitektur dan Tech Stack](#8-arsitektur-dan-tech-stack)
9. [Desain Data](#9-desain-data)
10. [Spesifikasi Backend (Supabase)](#10-spesifikasi-backend-supabase)
11. [UI/UX](#11-uiux)
12. [Rencana Pengujian](#12-rencana-pengujian)
13. [Timeline dan Deliverables](#13-timeline-dan-deliverables)
14. [Risiko, Glosarium, dan Lampiran](#14-risiko-glosarium-dan-lampiran)

## 1. Informasi Dokumen

| Atribut | Isi |
| --- | --- |
| Nama produk | SIAKAD UBAR (kampus fiktif Universitas Bandung After Rain) |
| Mata kuliah | Pemrograman Mobile II |
| Dosen pengampu | Erryck Norrys, S.Kom. |
| Kelas / semester | TIF K 24A / Ganjil 2026/2027 |
| Program studi | Teknik Informatika — Universitas Bandung After Rain |
| Platform | Android (Flutter), min. Android 8.0 (API 26) |
| Versi dokumen | 1.2 |
| Status | Final |
| Tanggal pengumpulan | Sesuai jadwal UAS (Januari 2027) |
| Repositori | GitHub, repository public `siakad-mobile-ubar` (link dicantumkan saat pengumpulan) |

### Anggota Tim

Kelompok [nomor kelompok], 4 anggota: Hilvan Yadhisnata, Adrian Zidan, Hafizul, dan Radhitias. Peran Anggota 2–4 dibagi dalam rapat kelompok. Setiap anggota memegang **satu peran pendukung** dan **satu modul aplikasi utuh** (layar Flutter, state, repository, query/RPC Supabase, dan unit test modul itu sendiri). Dengan begitu setiap orang mengerjakan frontend maupun backend, dan tidak ada yang hanya mengetik dokumen atau hanya mengerjakan backend.

| No | Nama | NIM | Peran pendukung | Modul yang dipegang (end-to-end) |
| --- | --- | --- | --- | --- |
| 1 | Hilvan Yadhisnata | 24552011163 | Ketua & Arsitek Aplikasi | Autentikasi, Profil, Data Master Admin, Mode Gelap |
| 2 | Belum dibagi (Adrian Zidan / Hafizul / Radhitias) | — | UI/UX Lead | KRS & Perwalian, Dashboard |
| 3 | Belum dibagi (Adrian Zidan / Hafizul / Radhitias) | — | Backend & Database Lead | Jadwal, Presensi, Cache Offline |
| 4 | Belum dibagi (Adrian Zidan / Hafizul / Radhitias) | — | QA & Dokumentasi Lead | Nilai/KHS/Transkrip, Pengumuman & Notifikasi |

### 1.1 Rincian Tanggung Jawab

**Anggota 1 — Ketua & Arsitek Aplikasi**
- Peran pendukung: membuat repo dan project Flutter, menyusun struktur folder (bagian 8.2), `go_router` + route guard, inisialisasi Supabase client, memimpin rapat mingguan, dan membuat APK release.
- Modul: FR-01–04 (login, sesi, logout, password), FR-07 (profil), FR-24–25 (CRUD data master, periode KRS), FR-26 (mode gelap).
- Layar: SC-01, SC-02, SC-12, SC-13.

**Anggota 2 — UI/UX Lead**
- Peran pendukung: wireframe dan mockup Figma, design system (bagian 11.3), `ThemeData`, dan komponen bersama di `presentation/widgets/` (kartu, tombol, state loading/kosong/error), serta slide presentasi.
- Modul: FR-05–06 (dashboard mahasiswa & dosen), FR-08–12 (KRS, validasi SKS & bentrok, pengajuan, persetujuan dosen wali), FR-28 (data KRS per mata kuliah untuk admin).
- Layar: SC-03, SC-04, SC-05, SC-06.

**Anggota 3 — Backend & Database Lead**
- Peran pendukung: project Supabase, ERD, migrasi SQL, Row Level Security (RLS), fungsi RPC, seed data dummy dan akun demo, serta penanganan error standar (bagian 10).
- Modul: FR-13–14 (jadwal kuliah & ujian), FR-19–21 (presensi, QR, rekap), FR-27 (cache offline).
- Layar: SC-07, SC-10.

**Anggota 4 — QA & Dokumentasi Lead**
- Peran pendukung: menyusun test plan dan lembar test case (bagian 12), mengisi PRD dan README, merekap laporan pengujian, serta mengedit video demo.
- Modul: FR-15–18 (input nilai, KHS, transkrip, ekspor PDF), FR-22–23 (pengumuman, push notification FCM), FR-29 (laporan akademik).
- Layar: SC-08, SC-09, SC-11.

### 1.2 Pemerataan Beban Kerja

Beban diukur dengan story point (SP): 1 = sangat kecil, 2 = kecil, 3 = sedang, 5 = besar, 8 = sangat besar. Selisih antaranggota maksimal 2 SP, dan setiap peran pendukung diperkirakan setara ±6 SP.

| Anggota | Fitur yang dikerjakan (SP) | SP fitur | Peran pendukung | Total |
| --- | --- | --- | --- | --- |
| 1 | FR-01 (3), 02 (2), 03 (1), 04 (2), 07 (2), 24 (8), 25 (2), 26 (2) | 22 | ±6 | ±28 |
| 2 | FR-05 (3), 06 (2), 08 (2), 09 (5), 10 (3), 11 (3), 12 (3), 28 (2) | 23 | ±6 | ±29 |
| 3 | FR-13 (3), 14 (2), 19 (5), 20 (5), 21 (3), 27 (5) | 23 | ±6 | ±29 |
| 4 | FR-15 (5), 16 (3), 17 (3), 18 (3), 22 (2), 23 (5), 29 (3) | 24 | ±6 | ±30 |

### 1.3 Aturan Kerja Tim

- **Pekerjaan bersama:** setiap anggota menulis unit test dan test case untuk modulnya sendiri, ikut uji silang modul anggota lain, dan mempresentasikan modulnya saat demo.
- **Review bergilir:** pull request Anggota 1 direview Anggota 2, Anggota 2 oleh 3, Anggota 3 oleh 4, dan Anggota 4 oleh 1.
- **Query dan RPC:** setiap anggota menulis query dan RPC Supabase untuk modulnya sendiri dengan mengikuti skema, RLS, dan pola error dari Anggota 3.
- **Progres:** tugas dicatat di GitHub Projects (kolom To Do / In Progress / Review / Done) dan dicek setiap rapat mingguan, Senin pukul 19.00 secara daring.
- **Penyeimbangan ulang:** jika seorang anggota tertinggal lebih dari 1 minggu atau bebannya terasa lebih berat, satu fitur Should/Could dipindahkan ke anggota dengan SP terendah, lalu dicatat di riwayat revisi.

### Riwayat Revisi

| Versi | Tanggal | Penulis | Perubahan |
| --- | --- | --- | --- |
| 0.1 | 13-12-2026 | Hilvan Yadhisnata | Draft awal |
| 0.2 | 26-12-2026 | Hilvan Yadhisnata | Menambahkan ketentuan wajib UAS (bagian 2.5) serta menyesuaikan FR, aturan bisnis, dan pengujian |
| 1.0 | 28-12-2026 | Hilvan Yadhisnata | Backend Supabase, seluruh isian dilengkapi, timeline 4 minggu |
| 1.1 | 28-12-2026 | Hilvan Yadhisnata | Alur branch: main, dev, dan branch per anggota |
| 1.2 | 28-12-2026 | Hilvan Yadhisnata | Nama anggota kelompok; Hilvan sebagai Anggota 1 |

## 2. Ringkasan dan Tujuan Produk

**Ringkasan:** SIAKAD UBAR adalah aplikasi Android berbasis Flutter yang memungkinkan mahasiswa, dosen, dan admin akademik mengakses layanan SIAKAD seperti KRS, jadwal, nilai, KHS, presensi, dan pengumuman langsung dari ponsel.

### 2.1 Latar Belakang

Layanan akademik seperti pengisian KRS, pengecekan jadwal, dan nilai umumnya diakses melalui SIAKAD berbasis web yang kurang nyaman dibuka di ponsel. Mahasiswa sering perlu mengecek jadwal dan nilai saat berada di luar kampus, dosen perlu menginput nilai tanpa harus membuka laptop, dan pengumuman akademik sering tersebar di grup percakapan sehingga mudah terlewat. Aplikasi mobile yang terhubung ke satu basis data membuat alur akademik, dari data yang dibuat admin, pengisian KRS oleh mahasiswa, sampai pemberian nilai oleh dosen, dapat diakses dari ponsel.

### 2.2 Rumusan Masalah

1. Bagaimana mahasiswa dapat mengisi dan memantau KRS melalui perangkat mobile?
2. Bagaimana dosen dapat menginput nilai dan presensi tanpa membuka komputer?
3. Bagaimana admin dapat mengelola data akademik dan menyampaikan informasi tepat waktu melalui notifikasi?

### 2.3 Tujuan

- Membangun aplikasi SIAKAD Android dengan Flutter yang terhubung ke backend Supabase (PostgreSQL, Auth, dan RLS).
- Menerapkan materi Pemrograman Mobile II: state management, konsumsi API, penyimpanan lokal, autentikasi, notifikasi, dan arsitektur berlapis.
- Memenuhi seluruh ketentuan wajib UAS pada bagian 2.5, termasuk alur admin → KRS mahasiswa → nilai dosen yang saling terhubung.

### 2.4 Metrik Keberhasilan

| Metrik | Target | Cara ukur |
| --- | --- | --- |
| Fitur prioritas Must terselesaikan | 100% | Checklist kebutuhan fungsional (bagian 5) |
| Test case lulus | ≥ 90% | Laporan pengujian (bagian 12) |
| Waktu muat halaman utama | < 3 detik | Uji manual di HP Android anggota tim |
| Crash saat demo | 0 | Demo di depan dosen |
| Skor usability (SUS) | ≥ 70 | Kuesioner ke 10 responden |

### 2.5 Ketentuan Wajib UAS

Ketentuan berikut diambil dari soal UAS dan disesuaikan untuk Flutter. Semua poin di sini wajib dipenuhi. Jika ada bagian lain PRD yang bertentangan, bagian inilah yang dipakai.

**a. Ketentuan umum**

- Platform: Flutter (Dart) dengan pendekatan OOP.
- Tampilan: aplikasi mobile berbasis halaman dan form.
- Penyimpanan: data tersimpan di database Supabase (PostgreSQL) sehingga tetap ada setelah aplikasi ditutup lalu dibuka lagi. Cache lokal (Hive) hanya dipakai untuk membaca data saat offline.
- Alur saling terhubung: data yang dibuat admin dipakai mahasiswa untuk mengisi KRS, lalu dipakai dosen untuk memberi nilai. Aplikasi yang hanya berisi kumpulan halaman CRUD tidak memenuhi ketentuan.
- Setiap anggota wajib memahami seluruh sistem, bukan hanya modul yang dikerjakannya.

**b. Aplikasi stabil**

- Aplikasi tidak boleh crash, termasuk saat input kosong atau tipe datanya salah.
- Setiap form punya validasi. Kolom SKS, kapasitas, dan nilai hanya menerima angka.
- Semua fitur inti pada poin d berjalan.

**c. Login dan tiga peran**

- Login memakai username dan password. Login ditolak dengan pesan error jika salah satunya keliru.
- Setelah login, pengguna diarahkan ke dashboard sesuai perannya: Admin/BAAK, Dosen, atau Mahasiswa.
- Pengguna tidak bisa membuka halaman milik peran lain.
- Setiap dashboard punya tombol Logout yang kembali ke halaman login.
- Minimal satu akun uji untuk tiap peran, dicantumkan di README.

**d. Fitur wajib per peran**

| Peran | Halaman | Fitur wajib |
| --- | --- | --- |
| Admin | Data Mahasiswa | Tambah, lihat, ubah, hapus: NIM, nama, prodi, angkatan |
| Admin | Data Dosen | Tambah, lihat, ubah, hapus: NIDN, nama, prodi |
| Admin | Mata Kuliah | Tambah, lihat, ubah, hapus: kode, nama, SKS |
| Admin | Kelas Perkuliahan | Membuat kelas, memilih dosen pengampu, menentukan kapasitas |
| Admin | Jadwal Perkuliahan | Mengatur hari, jam, dan ruangan |
| Admin | Data KRS | Melihat mahasiswa yang mengambil mata kuliah tertentu |
| Admin | Laporan Akademik | Rekap mahasiswa, kelas, KRS, dan nilai |
| Dosen | Profil | Menampilkan NIDN, nama, dan prodi |
| Dosen | Jadwal Mengajar | Menampilkan kelas yang diampu |
| Dosen | Daftar Mahasiswa | Menampilkan mahasiswa di setiap kelas yang diampu |
| Dosen | Input Nilai | Memasukkan nilai kehadiran, tugas, UTS, dan UAS |
| Dosen | Ubah Nilai | Memperbarui nilai yang sudah dimasukkan |
| Dosen | Rekap Nilai | Menampilkan semua nilai di kelas yang diampu |
| Mahasiswa | Profil | Melihat identitas |
| Mahasiswa | Mata Kuliah | Melihat daftar mata kuliah dan kelas yang tersedia |
| Mahasiswa | Pengisian KRS | Memilih mata kuliah, dengan validasi kapasitas kelas dan mata kuliah dobel |
| Mahasiswa | KRS Saya | Melihat mata kuliah yang dipilih beserta total SKS |
| Mahasiswa | Jadwal | Melihat jadwal berdasarkan KRS |
| Mahasiswa | Nilai | Melihat nilai per mata kuliah |
| Mahasiswa | Transkrip | Melihat rekap nilai dan IPK |

Semua data dikelola lewat aplikasi, tidak ditulis langsung di kode. Setiap peran juga punya menu Logout.

**e. Rumus nilai**

Nilai akhir: NA = 0,1 × Kehadiran + 0,2 × Tugas + 0,3 × UTS + 0,4 × UAS. NA dikonversi ke nilai huruf A–E dengan batas pada BR-03, dan batas itu dicantumkan di README.

**f. Class wajib (Dart)**

| Class | Fungsi | Lokasi |
| --- | --- | --- |
| Pengguna (abstract) | Class induk: username, password, nama; login(), logout(), tampilkanMenu() | data/models/ |
| Admin, Dosen, Mahasiswa | extends Pengguna | data/models/ |
| MataKuliah | Data mata kuliah | data/models/ |
| KelasKuliah | Kelas, dosen pengampu, kapasitas, dan jadwal | data/models/ |
| KRS | Pengambilan mata kuliah beserta validasinya | data/models/ |
| Nilai | Menyimpan nilai, menghitung NA dan nilai huruf | data/models/ |
| Siakad | Mengatur alur dan state aplikasi | providers/ |
| Penyimpanan | Membaca dan menyimpan data ke Supabase serta cache lokal | data/datasources/ |

**g. README.md wajib berisi**

- Nama dan deskripsi singkat aplikasi
- Daftar anggota (nama, NPM, peran)
- Akun uji untuk Admin, Dosen, dan Mahasiswa
- Aturan konversi nilai akhir ke nilai huruf
- Minimal 2 screenshot aplikasi
- Cara menjalankan: git clone, flutter pub get, lalu flutter run


## 3. Ruang Lingkup

### 3.1 Termasuk (In-Scope)

- Login multi-peran: Mahasiswa, Dosen, Admin.
- Dashboard ringkasan per peran.
- KRS online beserta persetujuan dosen wali.
- Jadwal kuliah dan jadwal ujian.
- Nilai per semester, KHS, transkrip, IPK.
- Presensi kuliah (manual oleh dosen atau QR code).
- Pengumuman akademik dengan push notification.
- Profil pengguna dan ubah kata sandi.
- CRUD data master oleh Admin (mahasiswa, dosen, mata kuliah, kelas).

### 3.2 Tidak Termasuk (Out-of-Scope)

- Pembayaran UKT dan integrasi payment gateway.
- Versi iOS dan web (cukup Android).
- E-learning (upload materi, kuis).
- Integrasi dengan PDDikti / SIAKAD kampus asli.

### 3.3 Asumsi

- Data yang dipakai adalah data dummy, bukan data mahasiswa asli.
- Backend memakai Supabase paket gratis (cloud), sehingga dapat diakses dari HP mana pun saat demo.
- Pengguna memiliki koneksi internet; fitur offline hanya untuk melihat data yang sudah di-cache.

### 3.4 Batasan

- Waktu pengerjaan 4 minggu (28 Desember 2026 – 24 Januari 2027), tim 4 orang.
- Flutter 3.x stable dan Dart 3.x; versi pastinya dicatat di README.
- Wajib memenuhi ketentuan UAS bagian 2.5. Kunci `service_role` Supabase tidak boleh ada di aplikasi maupun repository.

## 4. Peran Pengguna dan Persona

### 4.1 Hak Akses per Peran

| Fitur | Mahasiswa | Dosen | Admin |
| --- | --- | --- | --- |
| Login, profil, ubah password | Ya | Ya | Ya |
| Isi KRS | Ya | — | Atur periode |
| Setujui KRS (dosen wali) | — | Ya | — |
| Lihat jadwal | Ya (miliknya) | Ya (mengajar) | Semua |
| Input nilai | — | Ya | Koreksi |
| Lihat nilai/KHS/transkrip | Ya | Mahasiswa bimbingan | Semua |
| Presensi | Scan / lihat | Buka sesi & rekap | Lihat rekap |
| Pengumuman | Baca | Buat (kelasnya) | Buat (semua) |
| Data KRS per mata kuliah, laporan akademik | — | — | Ya |
| CRUD data master | — | — | Ya |

### 4.2 Persona

**Persona 1 — Rina, Mahasiswa semester 5**

- Kebutuhan: cek jadwal dan nilai dengan cepat, isi KRS tanpa antre.
- Masalah: web SIAKAD lambat dan tidak nyaman di HP.
- Perangkat: Android kelas menengah, koneksi data seluler.

**Persona 2 — Pak Budi, Dosen dan dosen wali**

- Kebutuhan: input nilai dan presensi dari kelas, menyetujui KRS mahasiswa bimbingan.
- Masalah: harus membuka laptop untuk tugas administrasi kecil.

**Persona 3 — Ibu Sari, Staf BAAK (Admin)**

- Kebutuhan: mengelola data master dan menyebarkan pengumuman.
- Masalah: pengumuman sering tidak terbaca mahasiswa.

## 5. Kebutuhan Fungsional

Prioritas memakai MoSCoW: **Must** wajib untuk demo UAS, **Should** dikerjakan bila waktu cukup, **Could** nilai tambah, **Won't** ditunda.

| ID | Modul | Kebutuhan | Peran | Prioritas |
| --- | --- | --- | --- | --- |
| FR-01 | Autentikasi | Login dengan NIM/NIDN/username dan password | Semua | Must |
| FR-02 | Autentikasi | Sesi tersimpan (token) sehingga tidak perlu login ulang | Semua | Must |
| FR-03 | Autentikasi | Logout dan hapus token lokal | Semua | Must |
| FR-04 | Autentikasi | Lupa / ubah password | Semua | Should |
| FR-05 | Dashboard | Ringkasan: IPK, SKS, jadwal hari ini, pengumuman terbaru | Mahasiswa | Must |
| FR-06 | Dashboard | Ringkasan: kelas hari ini, KRS menunggu persetujuan | Dosen | Must |
| FR-07 | Profil | Lihat dan edit profil, unggah foto | Semua | Should |
| FR-08 | KRS | Lihat daftar mata kuliah yang ditawarkan semester aktif | Mahasiswa | Must |
| FR-09 | KRS | Tambah/hapus mata kuliah, validasi batas SKS sesuai IPS | Mahasiswa | Must |
| FR-10 | KRS | Validasi bentrok jadwal dan kuota kelas | Mahasiswa | Should |
| FR-11 | KRS | Ajukan KRS dan lihat status (draft, diajukan, disetujui, ditolak) | Mahasiswa | Must |
| FR-12 | KRS | Setujui / tolak KRS dengan catatan | Dosen wali | Must |
| FR-13 | Jadwal | Jadwal kuliah per hari/minggu | Mahasiswa, Dosen | Must |
| FR-14 | Jadwal | Jadwal ujian UTS/UAS | Mahasiswa | Should |
| FR-15 | Nilai | Input dan ubah nilai kehadiran, tugas, UTS, UAS; hitung nilai akhir dan huruf otomatis; rekap nilai per kelas | Dosen | Must |
| FR-16 | Nilai | Lihat KHS per semester dan IPS | Mahasiswa | Must |
| FR-17 | Nilai | Transkrip dan IPK kumulatif | Mahasiswa | Must |
| FR-18 | Nilai | Ekspor KHS/transkrip ke PDF | Mahasiswa | Could |
| FR-19 | Presensi | Dosen membuka sesi presensi dan menandai kehadiran | Dosen | Must |
| FR-20 | Presensi | Mahasiswa presensi dengan scan QR code | Mahasiswa | Could |
| FR-21 | Presensi | Rekap persentase kehadiran per mata kuliah | Mahasiswa, Dosen | Should |
| FR-22 | Pengumuman | Daftar dan detail pengumuman | Semua | Must |
| FR-23 | Pengumuman | Push notification saat pengumuman baru (FCM) | Semua | Should |
| FR-24 | Data master | CRUD mahasiswa, dosen, mata kuliah, kelas (dosen pengampu & kapasitas), jadwal (hari, jam, ruang), semester | Admin | Must |
| FR-25 | Data master | Atur periode KRS aktif | Admin | Must |
| FR-26 | Umum | Mode gelap | Semua | Could |
| FR-27 | Umum | Cache data terakhir untuk dibaca saat offline | Semua | Could |
| FR-28 | Data master | Lihat mahasiswa yang mengambil mata kuliah tertentu | Admin | Must |
| FR-29 | Laporan | Rekap mahasiswa, kelas, KRS, dan nilai | Admin | Must |

### Aturan Bisnis

- **BR-01** Batas SKS: IPS ≥ 3,00 maks 24 SKS; 2,50–2,99 maks 21; 2,00–2,49 maks 18; < 2,00 maks 15. Mahasiswa semester 1 memakai batas 24 SKS.
- **BR-02** Nilai akhir = 0,1 × kehadiran + 0,2 × tugas + 0,3 × UTS + 0,4 × UAS (ketentuan UAS, tidak diubah).
- **BR-03** Konversi huruf: A ≥ 85, B 70–84, C 55–69, D 40–54, E < 40. Batas ini ditentukan kelompok dan wajib dicantumkan di README.
- **BR-04** KRS hanya bisa diubah saat status draft atau ditolak, dan dalam periode KRS aktif.
- **BR-05** Mahasiswa dengan kehadiran < 75% tidak boleh ikut UAS (ditandai di rekap).

## 6. User Stories dan Acceptance Criteria

Format: *Sebagai (peran), saya ingin (aksi), agar (manfaat).* Acceptance criteria memakai pola Given–When–Then. Buat satu cerita untuk setiap FR berprioritas Must.

| ID | User story | Acceptance criteria | Ref. FR |
| --- | --- | --- | --- |
| US-01 | Sebagai mahasiswa, saya ingin login dengan NIM agar bisa mengakses data akademik saya. | Given NIM dan password benar, When tekan Login, Then masuk ke dashboard mahasiswa. Given password salah, Then muncul pesan "NIM atau password salah" dan tetap di halaman login. | FR-01, FR-02 |
| US-02 | Sebagai mahasiswa, saya ingin memilih mata kuliah KRS agar terdaftar di kelas semester ini. | Given periode KRS aktif, When menambah mata kuliah, Then total SKS bertambah. When total melebihi batas BR-01, Then tombol tambah nonaktif dan muncul peringatan. | FR-08, FR-09 |
| US-03 | Sebagai mahasiswa, saya ingin mengajukan KRS agar bisa disetujui dosen wali. | When tekan Ajukan, Then status berubah menjadi "Diajukan" dan KRS tidak bisa diubah. Dosen wali menerima notifikasi. | FR-11 |
| US-04 | Sebagai dosen wali, saya ingin menyetujui atau menolak KRS agar mahasiswa bisa mulai kuliah. | When tekan Tolak, Then wajib mengisi catatan. Status di sisi mahasiswa berubah dalam ≤ 5 detik setelah refresh. | FR-12 |
| US-05 | Sebagai mahasiswa, saya ingin melihat jadwal hari ini agar tidak terlambat kuliah. | Then tampil mata kuliah, jam, ruang, dan dosen, terurut berdasarkan jam mulai. Hari tanpa kuliah menampilkan state kosong. | FR-13 |
| US-06 | Sebagai dosen, saya ingin menginput nilai agar nilai akhir dihitung otomatis. | Given nilai 0–100, When simpan, Then nilai akhir dan huruf sesuai BR-02 dan BR-03. Nilai di luar 0–100 ditolak. | FR-15 |
| US-07 | Sebagai mahasiswa, saya ingin melihat KHS agar tahu IPS saya. | Then tampil daftar mata kuliah, SKS, nilai huruf, dan IPS. Dropdown semester mengganti data tanpa reload aplikasi. | FR-16 |
| US-08 | Sebagai dosen, saya ingin membuka sesi presensi agar kehadiran tercatat. | When sesi dibuka, Then daftar mahasiswa kelas tampil dengan status Hadir/Izin/Sakit/Alpa; simpan menyimpan semua status sekaligus. | FR-19 |
| US-09 | Sebagai admin, saya ingin membuat pengumuman agar mahasiswa langsung tahu. | When pengumuman diterbitkan, Then muncul di daftar dan push notification terkirim ke peran sasaran. | FR-22, FR-23 |
| US-10 | Sebagai admin, saya ingin mengelola data mata kuliah agar penawaran KRS selalu benar. | Form tambah/edit memvalidasi kode unik dan SKS 1–6; hapus meminta konfirmasi. | FR-24 |

## 7. Kebutuhan Non-Fungsional

| ID | Kategori | Kebutuhan | Target terukur |
| --- | --- | --- | --- |
| NFR-01 | Performa | Waktu muat layar setelah data diterima | < 1 detik; panggilan API < 3 detik |
| NFR-02 | Performa | Animasi dan scroll mulus | 60 fps di perangkat uji |
| NFR-03 | Keamanan | Password di-hash di server | Supabase Auth (bcrypt) |
| NFR-04 | Keamanan | Sesi disimpan aman | Token sesi Supabase disimpan di flutter_secure_storage |
| NFR-05 | Keamanan | Akses data dibatasi per peran | RLS aktif di semua tabel; aplikasi hanya memakai anon key |
| NFR-06 | Keamanan | Komunikasi terenkripsi | HTTPS bawaan Supabase |
| NFR-07 | Keandalan | Error jaringan ditangani | Pesan ramah + tombol Coba lagi, tidak crash |
| NFR-08 | Usability | Konsisten dengan Material Design 3 | Skor SUS ≥ 70 |
| NFR-09 | Aksesibilitas | Ukuran target sentuh dan kontras | Target ≥ 48 dp, kontras teks ≥ 4,5:1 |
| NFR-10 | Kompatibilitas | Versi Android | Android 8.0 (API 26) ke atas, layar 5–7 inci |
| NFR-11 | Maintainability | Kode terstruktur dan terdokumentasi | Arsitektur berlapis, `flutter analyze` tanpa error |
| NFR-12 | Ukuran | Ukuran APK release | < 30 MB (split per ABI) |

## 8. Arsitektur dan Tech Stack

Aplikasi memakai arsitektur berlapis (clean architecture sederhana) dengan pola repository. Layar hanya berbicara dengan provider, provider dengan repository, dan hanya repository yang memanggil Supabase. Dengan begitu sumber data bisa diganti dengan mock saat pengujian tanpa mengubah layar.

| Lapisan | Isi | Bergantung ke |
| --- | --- | --- |
| Presentation | Screens & widgets: Login, Dashboard, KRS, Jadwal, Nilai, Presensi, Pengumuman, Profil, Data Master | State management |
| State management | Provider (ChangeNotifier per fitur) | Repository |
| Repository | AuthRepository, MasterRepository, KrsRepository, NilaiRepository, PresensiRepository, PengumumanRepository | Remote & local data source |
| Remote data source | supabase_flutter: Auth, query tabel, RPC, Storage | Supabase (HTTPS + JSON) |
| Local data source | flutter_secure_storage (sesi), Hive (cache) | Penyimpanan perangkat |
| Backend | Supabase: Auth, PostgREST, fungsi RPC (PL/pgSQL), RLS, Storage, Edge Function | PostgreSQL |
| Database | PostgreSQL (Supabase) | — |

Setiap panah hanya mengarah ke bawah: widget tidak pernah memanggil Supabase secara langsung.

### 8.1 Tech Stack

| Komponen | Pilihan | Alasan |
| --- | --- | --- |
| Framework | Flutter 3.x stable, Dart 3.x | Ketentuan mata kuliah |
| State management | Provider | Sederhana, resmi direkomendasikan tim Flutter, mudah dijelaskan setiap anggota saat demo |
| Routing | go_router | Route guard berdasarkan peran |
| Backend client | supabase_flutter | Auth, query, RPC, dan Storage dalam satu paket resmi |
| Model JSON | json_serializable | Parsing aman bertipe |
| Penyimpanan aman | flutter_secure_storage | Menyimpan sesi Supabase |
| Cache lokal | hive | Mode offline |
| Notifikasi | firebase_messaging + flutter_local_notifications | Push pengumuman |
| QR presensi | mobile_scanner, qr_flutter | Scan & tampilkan QR |
| PDF | pdf + printing | Ekspor KHS (Could) |
| UI | google_fonts, shimmer | Tampilan dan loading |
| Backend | Supabase (paket gratis) | Database, Auth, dan REST API siap pakai tanpa server sendiri; dapat diakses HP saat demo |
| Database | PostgreSQL (Supabase) | Relasional, mendukung foreign key, view, trigger, dan RLS |
| Tools | Git + GitHub, Figma, Supabase CLI, Android Studio / VS Code | Kolaborasi, migrasi, dan uji |

### 8.2 Struktur Folder

```text
lib/
├── main.dart
├── core/
│   ├── constants/      # warna, string, nama tabel
│   ├── supabase/       # inisialisasi client, penanganan error
│   ├── router/         # go_router + guard peran
│   ├── theme/          # ThemeData Material 3
│   └── utils/          # formatter, validator, hitung nilai
├── data/
│   ├── models/         # Pengguna, MataKuliah, KelasKuliah, Krs, Nilai, ...
│   ├── datasources/    # supabase_ds.dart, local_ds.dart
│   └── repositories/   # auth_repo.dart, krs_repo.dart, ...
├── providers/          # siakad_provider.dart, auth_provider.dart, ...
└── presentation/
    ├── auth/
    ├── dashboard/
    ├── admin/
    ├── krs/
    ├── jadwal/
    ├── nilai/
    ├── presensi/
    ├── pengumuman/
    ├── profil/
    └── widgets/        # komponen bersama
supabase/
├── migrations/         # skema tabel, RLS, view, RPC (SQL)
├── seed.sql            # data dummy dan akun demo
└── functions/          # Edge Function kirim notifikasi FCM
test/                   # unit & widget test
integration_test/
```

### 8.3 Konvensi

- Nama file `snake_case.dart`, kelas `PascalCase`, variabel `camelCase`; tabel dan kolom database `snake_case`.
- Branch Git: `main` untuk rilis (hanya diisi dari `dev` menjelang demo), `dev` untuk integrasi (default branch), dan satu branch kerja per anggota dengan nama anggota (mis. `Hilvan`). Setiap anggota bekerja di branch-nya sendiri lalu membuka pull request ke `dev`; commit mengikuti Conventional Commits (`feat:`, `fix:`).
- `flutter analyze` dan `dart format` dijalankan sebelum setiap pull request.
- URL dan anon key Supabase dibaca dari `--dart-define` atau file `.env` yang tidak di-commit; contoh nilainya ada di `.env.example`.

## 9. Desain Data

Database PostgreSQL di Supabase dengan 12 tabel inti. Akun login disimpan oleh Supabase Auth (`auth.users`); tabel `profiles` menyimpan peran setiap akun. ERD dilampirkan di bagian 14.

| Tabel | Kolom utama | Keterangan |
| --- | --- | --- |
| profiles | id (PK, FK auth.users), username, role (admin/dosen/mahasiswa), nama, fcm_token | Akun dan peran semua pengguna |
| mahasiswa | nim (PK), profile_id (FK), prodi, angkatan, dosen_wali (FK dosen), foto_url | Profil mahasiswa |
| dosen | nidn (PK), profile_id (FK), prodi, email, no_hp | Profil dosen |
| semester | id, nama (mis. Ganjil 2026/2027), krs_mulai, krs_selesai, is_aktif | Periode akademik dan periode KRS |
| mata_kuliah | kode (PK), nama, sks, semester_ke | Kurikulum |
| kelas | id, kode_mk (FK), nidn (FK), semester_id (FK), nama_kelas, kapasitas | Kelas perkuliahan dan dosen pengampu |
| jadwal | id, kelas_id (FK), jenis (kuliah/uts/uas), hari, tanggal, jam_mulai, jam_selesai, ruang | Jadwal kuliah mingguan dan jadwal ujian per kelas |
| krs | id, nim (FK), semester_id (FK), status (draft/diajukan/disetujui/ditolak), catatan_wali, diajukan_at, disetujui_at | Header KRS |
| krs_detail | id, krs_id (FK), kelas_id (FK) | Kelas yang diambil |
| nilai | id, krs_detail_id (FK, unik), kehadiran, tugas, uts, uas, nilai_akhir, huruf | Nilai per kelas; nilai_akhir dan huruf diisi trigger |
| presensi | id, kelas_id (FK), nim (FK), pertemuan_ke, tanggal, status (H/I/S/A) | Kehadiran |
| pengumuman | id, judul, isi, target_role, created_by (FK profiles), created_at | Informasi akademik |

### Relasi Utama

- auth.users 1–1 profiles; profiles 1–1 mahasiswa / dosen
- dosen 1–N mahasiswa (sebagai dosen wali)
- mata_kuliah 1–N kelas; dosen 1–N kelas; semester 1–N kelas; kelas 1–N jadwal
- mahasiswa 1–N krs; krs 1–N krs_detail; kelas 1–N krs_detail
- krs_detail 1–1 nilai
- kelas 1–N presensi; mahasiswa 1–N presensi

### Row Level Security (RLS)

| Tabel | Mahasiswa | Dosen | Admin |
| --- | --- | --- | --- |
| profiles, mahasiswa, dosen | Baca data sendiri | Baca data sendiri dan mahasiswa di kelasnya | Baca dan tulis semua |
| semester, mata_kuliah, kelas, jadwal | Baca | Baca | Baca dan tulis semua |
| krs, krs_detail | Baca dan tulis milik sendiri selama status draft/ditolak dan periode KRS aktif | Baca dan ubah status KRS mahasiswa bimbingan | Baca semua |
| nilai | Baca milik sendiri | Baca dan tulis nilai di kelas yang diampu | Baca semua, koreksi |
| presensi | Baca milik sendiri | Baca dan tulis di kelas yang diampu | Baca semua |
| pengumuman | Baca sesuai target_role | Baca; tulis untuk kelasnya | Baca dan tulis semua |

Peran pengguna dibaca dari `profiles.role` melalui fungsi `auth_role()` yang dipakai di setiap kebijakan RLS.

### Penyimpanan Lokal (di aplikasi)

| Data | Penyimpanan | Alasan |
| --- | --- | --- |
| Sesi Supabase (access & refresh token) | flutter_secure_storage | Terenkripsi oleh Keystore Android |
| Preferensi (tema, bahasa) | shared_preferences | Data kecil, tidak sensitif |
| Cache jadwal, KHS, pengumuman | Hive | Dibaca saat offline (FR-27) |

## 10. Spesifikasi Backend (Supabase)

Aplikasi berkomunikasi dengan Supabase melalui paket `supabase_flutter` (REST + JSON lewat HTTPS). Semua permintaan membawa token sesi pengguna secara otomatis, dan hak aksesnya dibatasi oleh RLS (bagian 9). Logika yang harus konsisten, seperti validasi KRS dan perhitungan nilai, ditulis sebagai fungsi RPC atau trigger di database, bukan di aplikasi.

| Operasi | Panggilan Supabase | Peran | Ref. FR |
| --- | --- | --- | --- |
| Login | `auth.signInWithPassword` (username diubah ke email `<username>@siakad.app`) | Semua | FR-01 |
| Sesi tersimpan | `auth.currentSession`, refresh token otomatis | Semua | FR-02 |
| Logout | `auth.signOut` | Semua | FR-03 |
| Ubah password | `auth.updateUser(password)` | Semua | FR-04 |
| Profil | `select` profiles + mahasiswa/dosen milik `auth.uid()`; foto ke Storage bucket `avatar` | Semua | FR-07 |
| Dashboard | RPC `dashboard_mahasiswa()` / `dashboard_dosen()` | Mahasiswa, Dosen | FR-05, FR-06 |
| Kelas ditawarkan | `select` view `v_kelas_ditawarkan` (kelas, mata kuliah, dosen, jadwal, sisa kapasitas) | Mahasiswa | FR-08 |
| Tambah kelas ke KRS | RPC `krs_tambah(kelas_id)`: cek periode, batas SKS, bentrok jadwal, kapasitas, mata kuliah dobel | Mahasiswa | FR-09, FR-10 |
| Hapus kelas dari KRS | `delete` krs_detail (RLS: milik sendiri dan status draft) | Mahasiswa | FR-09 |
| KRS saya | `select` krs + krs_detail + kelas, total SKS | Mahasiswa | FR-11 |
| Ajukan KRS | RPC `krs_ajukan()` | Mahasiswa | FR-11 |
| Persetujuan KRS | `select` krs berstatus diajukan; RPC `krs_putuskan(krs_id, status, catatan)` | Dosen wali | FR-12 |
| Jadwal kuliah | `select` view `v_jadwal_saya` | Mahasiswa, Dosen | FR-13 |
| Jadwal ujian | `select` jadwal dengan `jenis` uts/uas pada kelas di KRS | Mahasiswa | FR-14 |
| Input / ubah nilai | `upsert` nilai; trigger `hitung_nilai` mengisi nilai_akhir dan huruf | Dosen | FR-15 |
| Rekap nilai kelas | `select` view `v_nilai_kelas` | Dosen | FR-15 |
| KHS dan IPS | RPC `khs(semester_id)` | Mahasiswa | FR-16 |
| Transkrip dan IPK | RPC `transkrip()` | Mahasiswa | FR-17 |
| Presensi | `upsert` presensi satu pertemuan | Dosen | FR-19 |
| Presensi QR | RPC `presensi_qr(kode)` | Mahasiswa | FR-20 |
| Rekap kehadiran | `select` view `v_rekap_presensi` | Mahasiswa, Dosen | FR-21 |
| Pengumuman | `select` pengumuman `order(created_at).range()`; `insert` oleh dosen/admin | Semua | FR-22 |
| Push notification | Database webhook → Edge Function `kirim-notifikasi` → FCM | Semua | FR-23 |
| CRUD data master | `select/insert/update/delete` mahasiswa, dosen, mata_kuliah, kelas, jadwal, semester; akun baru lewat Edge Function `buat-akun` | Admin | FR-24 |
| Periode KRS | `update` semester (krs_mulai, krs_selesai, is_aktif) | Admin | FR-25 |
| Data KRS per mata kuliah | `select` view `v_krs_per_mk` | Admin | FR-28 |
| Laporan akademik | RPC `laporan_akademik(semester_id)` | Admin | FR-29 |

### Contoh Pemanggilan

```dart
final res = await supabase.auth.signInWithPassword(
  email: '2455201001@siakad.app',
  password: 'demo123',
);
final profil = await supabase
    .from('profiles')
    .select('username, nama, role')
    .eq('id', res.user!.id)
    .single();
// {"username": "2455201001", "nama": "Rina Putri", "role": "mahasiswa"}
```

### Penanganan Error

| Sumber error | Arti | Perilaku aplikasi |
| --- | --- | --- |
| AuthException (invalid credentials) | Username atau password salah | Pesan "Username atau password salah", tetap di login |
| AuthException (session expired) | Sesi kedaluwarsa dan gagal diperbarui | Hapus sesi, arahkan ke login |
| PostgrestException 42501 | Ditolak RLS (peran tidak berhak) | Tampilkan "Akses ditolak" |
| PostgrestException P0001 | Validasi RPC gagal (mis. SKS melebihi batas) | Tampilkan pesan dari RPC |
| PostgrestException 23505 | Data duplikat (mis. kode mata kuliah sudah ada) | Pesan per field di form |
| SocketException / timeout | Tidak ada koneksi | Tampilkan cache atau pesan offline + tombol Coba lagi |

## 11. UI/UX

Desain dibuat di Figma (link dicantumkan di README) dan memakai Material Design 3. Navigasi utama berupa bottom navigation bar dengan 4–5 tab per peran.

### 11.1 Daftar Layar

| Kode | Layar | Peran | Komponen utama | State yang wajib ada |
| --- | --- | --- | --- | --- |
| SC-01 | Splash | Semua | Logo, cek token | Loading |
| SC-02 | Login | Semua | TextFormField, tombol, tampilkan/sembunyikan password | Error validasi, loading |
| SC-03 | Dashboard Mahasiswa | Mahasiswa | Kartu IPK/SKS, jadwal hari ini, pengumuman | Loading (shimmer), kosong, error |
| SC-04 | Dashboard Dosen | Dosen | Kelas hari ini, jumlah KRS menunggu | Loading, kosong, error |
| SC-05 | KRS | Mahasiswa | Daftar kelas, counter SKS, tombol Ajukan | Di luar periode, melebihi SKS, terkirim |
| SC-06 | Persetujuan KRS | Dosen | Daftar mahasiswa, detail, dialog catatan | Kosong |
| SC-07 | Jadwal | Mahasiswa, Dosen | TabBar Senin–Sabtu, kartu jadwal | Tidak ada kuliah |
| SC-08 | Input Nilai | Dosen | DataTable / list editable, tombol Simpan | Validasi 0–100 |
| SC-09 | KHS & Transkrip | Mahasiswa | Dropdown semester, tabel nilai, IPS/IPK | Belum ada nilai |
| SC-10 | Presensi | Dosen, Mahasiswa | Daftar H/I/S/A atau scanner QR | Izin kamera ditolak |
| SC-11 | Pengumuman | Semua | List + detail | Kosong |
| SC-12 | Profil | Semua | Foto, data diri, ubah password, logout | — |
| SC-13 | Admin: Data Master | Admin | List + search + FAB tambah, form | Konfirmasi hapus |

### 11.2 Alur Navigasi

1. Splash → token valid? Ya: Dashboard sesuai peran. Tidak: Login.
2. Login berhasil → Dashboard sesuai peran (route guard berdasarkan `role`).
3. Bottom nav Mahasiswa: Beranda · Jadwal · KRS · Nilai · Profil.
4. Bottom nav Dosen: Beranda · Jadwal · Kelas (nilai & presensi) · Perwalian · Profil.
5. Admin: Beranda · Data Master · Pengumuman · Profil.

### 11.3 Design System

| Elemen | Nilai |
| --- | --- |
| Warna primer | #1F5FAE, biru utama UBAR (seed color `ColorScheme.fromSeed`) |
| Warna sekunder | #7AB648, hijau utama UBAR |
| Status | Sukses hijau, peringatan kuning, error merah dari ColorScheme |
| Font | Poppins via google_fonts |
| Skala teks | Material 3 TextTheme (displaySmall … labelSmall) |
| Jarak | Kelipatan 8 dp |
| Radius sudut | 12 dp untuk kartu, 8 dp untuk tombol |
| Ikon | Material Icons |

## 12. Rencana Pengujian

### 12.1 Jenis Pengujian

| Jenis | Alat | Cakupan minimum |
| --- | --- | --- |
| Unit test | flutter_test, mocktail | Perhitungan nilai akhir/huruf, IPS/IPK, batas SKS, parsing model JSON |
| Widget test | flutter_test | Form login (validasi), kartu jadwal, counter SKS |
| Integration test | integration_test | Alur login → isi KRS → ajukan |
| Black-box (manual) | Lembar test case | Semua FR prioritas Must |
| Usability | Kuesioner SUS | 10 responden mahasiswa |
| Perangkat | HP fisik + emulator | HP Android anggota tim; emulator API 26 dan 34 |

### 12.2 Contoh Test Case Black-box

| ID | Skenario | Langkah | Hasil diharapkan | Hasil aktual | Status |
| --- | --- | --- | --- | --- | --- |
| TC-01 | Login valid | Isi NIM & password benar, tekan Login | Masuk dashboard mahasiswa |  |  |
| TC-02 | Login password salah | Isi password salah | Pesan error, tetap di login |  |  |
| TC-03 | Login field kosong | Tekan Login tanpa isi | Pesan "wajib diisi" per field |  |  |
| TC-04 | KRS melebihi SKS | Tambah kelas sampai melebihi batas | Tambah ditolak + peringatan |  |  |
| TC-05 | KRS bentrok jadwal | Pilih 2 kelas di jam sama | Muncul peringatan bentrok |  |  |
| TC-06 | Ajukan KRS | Tekan Ajukan | Status "Diajukan", tombol edit nonaktif |  |  |
| TC-07 | Input nilai > 100 | Isi UAS 120 | Ditolak dengan pesan validasi |  |  |
| TC-08 | Tanpa internet | Matikan data, buka Jadwal | Tampil cache / pesan offline, tidak crash |  |  |
| TC-09 | Sesi kedaluwarsa | Cabut sesi di dashboard Supabase, buka app | Diarahkan ke login |  |  |
| TC-10 | Push notification | Admin buat pengumuman | Notifikasi muncul di HP mahasiswa |  |  |
| TC-11 | Input salah tipe | Isi huruf di kolom SKS atau nilai | Ditolak dengan pesan validasi, tidak crash |  |  |
| TC-12 | Akses peran lain | Login sebagai mahasiswa, buka halaman admin atau ubah nilai lewat API | Halaman ditolak; RLS menolak query (42501) |  |  |
| TC-13 | Data tetap tersimpan | Tambah data, tutup aplikasi, buka lagi | Data masih ada |  |  |

### 12.3 Contoh Unit Test

```dart
test('nilai akhir 10-20-30-40 dan huruf', () {
  final n = hitungNilai(kehadiran: 90, tugas: 80, uts: 75, uas: 90);
  expect(n.akhir, closeTo(83.5, 0.01));
  expect(n.huruf, 'B');
});
```

## 13. Timeline dan Deliverables

Rencana 4 minggu, dari 28 Desember 2026 sampai pekan UAS Januari 2027. Setiap minggu ditutup dengan merge ke branch `main` dan demo internal. Jika jadwal UAS lebih awal, fitur Could (FR-18, FR-20, FR-26, FR-27) dikerjakan terakhir atau dilewati.

Setiap minggu keempat anggota bekerja paralel, sehingga tidak ada yang menunggu atau menganggur.

| Minggu | Tanggal | Anggota 1 (Ketua & Arsitek) | Anggota 2 (UI/UX) | Anggota 3 (Backend & DB) | Anggota 4 (QA & Dokumentasi) |
| --- | --- | --- | --- | --- | --- |
| 1 | 28 Des 2026 – 3 Jan 2027 | Setup repo, project Flutter, struktur folder, router, Supabase client; Splash & Login, sesi (FR-01–03) | Wireframe & mockup Figma, design system, ThemeData, komponen bersama | Project Supabase, ERD, migrasi tabel, RLS dasar, seed data dan akun demo | Finalisasi PRD, template test case; Pengumuman (FR-22) |
| 2 | 4 – 10 Jan 2027 | Profil & ubah password (FR-04, 07), CRUD mahasiswa & dosen (FR-24) | Daftar kelas KRS, tambah/hapus KRS, validasi SKS & bentrok (FR-08–10) | RPC validasi KRS, jadwal kuliah (FR-13), presensi oleh dosen (FR-19) | Input & ubah nilai, trigger hitung nilai (FR-15) |
| 3 | 11 – 17 Jan 2027 | CRUD mata kuliah, kelas, jadwal, semester, periode KRS (FR-24–25) | Ajukan KRS & persetujuan dosen wali (FR-11–12), data KRS admin (FR-28) | Jadwal ujian, rekap presensi (FR-14, 21), RLS lengkap | KHS & transkrip (FR-16–17), laporan akademik (FR-29) |
| 4 | 18 – 24 Jan 2027 | Mode gelap (FR-26), integrasi antarmodul, build APK release, README | Dashboard mahasiswa & dosen (FR-05–06), slide presentasi, screenshot | Presensi QR, cache offline (FR-20, 27), dokumentasi skema & RPC | Push notification FCM, ekspor PDF (FR-18, 23), laporan pengujian, video demo |

### Deliverables UAS

- [ ] Dokumen PRD ini (versi final, PDF) — Anggota 4
- [ ] Source code di repository GitHub dengan README sesuai bagian 2.5 poin g — Anggota 1
- [ ] File APK release (`flutter build apk --release`) — Anggota 1
- [ ] Folder `supabase/` (migrasi, RLS, RPC, seed, Edge Function) dan konfigurasi Firebase untuk FCM — Anggota 3
- [ ] Desain UI (link Figma) — Anggota 2
- [ ] Laporan pengujian (bagian 12) terisi — Anggota 4 (setiap anggota mengisi bagian modulnya)
- [ ] Video demo 5–10 menit diunggah ke Google Drive — Anggota 4 (setiap anggota merekam demo modulnya)
- [ ] Slide presentasi — Anggota 2 (setiap anggota mengisi slide modulnya)

### Akun Demo

| Peran | Username | Password |
| --- | --- | --- |
| Mahasiswa | 2455201001 | demo123 |
| Dosen | 0401018901 | demo123 |
| Admin | admin | demo123 |

### Pemetaan ke Kriteria Penilaian

Bobot di bawah adalah perkiraan tim, karena soal UAS tidak memuat rubrik. Kolom kanan menunjukkan bukti yang dinilai.

| Kriteria | Bobot | Bukti di proyek |
| --- | --- | --- |
| Kelengkapan fitur | 30% | Checklist FR Must, demo |
| Kualitas kode & arsitektur | 20% | Struktur folder, state management, `flutter analyze` |
| UI/UX | 20% | Figma, konsistensi design system |
| Pengujian | 10% | Unit test + test case black-box |
| Dokumentasi & presentasi | 20% | PRD, README, video, slide |

## 14. Risiko, Glosarium, dan Lampiran

### 14.1 Risiko dan Mitigasi

| Risiko | Dampak | Kemungkinan | Mitigasi |
| --- | --- | --- | --- |
| Skema database belum siap saat UI selesai | Tinggi | Sedang | Pakai mock repository dulu, ganti ke Supabase belakangan |
| Project Supabase gratis dijeda setelah 7 hari tidak aktif | Tinggi | Sedang | Buka dashboard Supabase sehari sebelum demo; siapkan video cadangan |
| Konfigurasi FCM gagal | Sedang | Sedang | Kerjakan di minggu 5; fitur Should, tidak memblokir demo |
| Anggota tim tidak aktif atau beban tidak seimbang | Tinggi | Sedang | Pembagian tugas tertulis per anggota (bagian 1.1–1.2), cek progres mingguan di GitHub Projects, pindahkan fitur Should/Could sesuai aturan penyeimbangan ulang (bagian 1.3) |
| Konflik merge Git | Sedang | Tinggi | Satu branch per fitur, pull request, merge kecil dan sering |
| Versi package tidak cocok | Sedang | Sedang | Kunci versi di `pubspec.lock`, catat versi Flutter di README |

### 14.2 Glosarium

| Istilah | Arti |
| --- | --- |
| SIAKAD | Sistem Informasi Akademik |
| KRS | Kartu Rencana Studi: daftar mata kuliah yang diambil satu semester |
| KHS | Kartu Hasil Studi: nilai satu semester |
| IPS / IPK | Indeks Prestasi Semester / Kumulatif |
| SKS | Satuan Kredit Semester |
| Dosen wali | Dosen pembimbing akademik yang menyetujui KRS |
| BAAK | Biro Administrasi Akademik dan Kemahasiswaan |
| FCM | Firebase Cloud Messaging, layanan push notification |
| Supabase | Layanan backend berbasis PostgreSQL dengan Auth, REST API, dan Storage |
| RLS | Row Level Security, aturan akses data per baris di PostgreSQL |
| RPC | Remote Procedure Call, fungsi SQL yang dipanggil dari aplikasi |
| MoSCoW | Metode prioritas Must, Should, Could, Won't |

### 14.3 Lampiran

- Lampiran A: ERD — gambar dari dbdiagram.io (`docs/erd.png`)
- Lampiran B: Wireframe & mockup — link Figma di README
- Lampiran C: Use case diagram dan activity diagram — `docs/`
- Lampiran D: Dokumentasi skema, RLS, dan RPC — folder `supabase/`
- Lampiran E: Screenshot aplikasi final — README dan `docs/screenshots/`

### 14.4 Persetujuan

| Peran | Nama | Tanda tangan | Tanggal |
| --- | --- | --- | --- |
| Ketua tim | Hilvan Yadhisnata |  |  |
| Dosen pengampu | Erryck Norrys, S.Kom. |  |  |
