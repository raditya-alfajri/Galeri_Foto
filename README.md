# Galeri Foto

## Deskripsi
Galeri Foto adalah aplikasi berbasis Flutter yang dibuat untuk memenuhi tugas kelompok mata kuliah Pemrograman Berorientasi Objek (PBO). Aplikasi ini digunakan untuk menyimpan, melihat, mencari, mengubah, dan menghapus foto.

Aplikasi menggunakan Supabase sebagai database online dan SQLite sebagai penyimpanan lokal.

## Anggota Kelompok

| No | Nama | NIM | Peran |
|---|---|---|---|
| 1 | [Nama Mahasiswa A] | [NIM] | Repo & Integrasi |
| 2 | [Nama Mahasiswa B] | [NIM] | Data & Halaman Galeri |
| 3 | [Nama Mahasiswa C] | [NIM] | Form & Dokumentasi |

## Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- SQLite
- Git dan GitHub

## Fitur Aplikasi

- Menampilkan daftar foto.
- Mencari foto berdasarkan judul.
- Melihat detail foto.
- Menambahkan foto.
- Mengedit foto dan deskripsi.
- Menghapus foto.
- Penyimpanan online dan lokal.

## Persiapan

Pastikan perangkat sudah memiliki:

- Flutter SDK
- Dart SDK
- Android Studio
- Git
- Akun Supabase

## Cara Setup Supabase

1. Buat proyek baru melalui dashboard Supabase.
2. Buka menu SQL Editor.
3. Pilih New Query.
4. Masukkan dan jalankan script SQL dari folder `supabase/setup.sql`.
5. Pastikan tabel `photos` berhasil dibuat.
6. Aktifkan RLS dan konfigurasi policy.
7. Aktifkan Realtime sesuai script.
8. Buka menu Storage.
9. Buat bucket dengan nama `photos`.
10. Atur policy Storage untuk kebutuhan upload, update, dan delete foto.

## Konfigurasi Environment

Buat file `env.json` pada folder utama proyek.

Isi file dengan format berikut:

```json
{
  "SUPABASE_URL": "URL_PROJECT_SUPABASE",
  "SUPABASE_PUBLISHABLE_KEY": "PUBLISHABLE_KEY"
}
```

Ganti nilai tersebut menggunakan Project URL dan Publishable Key dari dashboard Supabase.

**Catatan keamanan:**
- Jangan membagikan file `env.json` ke GitHub.
- Tambahkan `env.json` ke dalam `.gitignore`.
- Jangan menggunakan atau membagikan service_role key.

## Cara Menjalankan Aplikasi

1. Clone repository:

```bash
git clone https://github.com/raditya-alfajri/Galeri_Foto.git
```

2. Masuk ke folder proyek:

```bash
cd Galeri_Foto
```

3. Install dependency:

```bash
flutter pub get
```

4. Siapkan file `env.json` sesuai konfigurasi Supabase.

5. Jalankan aplikasi dengan konfigurasi environment:

```bash
flutter run --dart-define-from-file=env.json
```

Pastikan cara pembacaan konfigurasi pada `main.dart` sudah sesuai dengan perintah tersebut.

## Struktur Folder

```text
Galeri_Foto/
├── lib/
│   ├── models/
│   ├── services/
│   ├── pages/
│   ├── app_info.dart
│   └── main.dart
├── supabase/
│   └── setup.sql
├── env.example.json
├── .gitignore
├── pubspec.yaml
└── README.md
```

## Repository GitHub

https://github.com/raditya-alfajri/Galeri_Foto

## Mata Kuliah

Pemrograman Berorientasi Objek (DTI3019)

Studi Kasus 1: Galeri Foto

Pertemuan 13–15

Tahun Akademik 2026/2027