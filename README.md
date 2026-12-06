# Portofolio Marzhanda (`portofolio_marzhanda`)

Aplikasi portofolio profil diri berbasis **Flutter** yang dibangun untuk memenuhi tugas Evaluasi Tengah Semester (ETS) mata kuliah **Pengembangan Aplikasi Bergerak**. Aplikasi ini menerapkan arsitektur modular dengan Material Design 3, dukungan tema terang/gelap (*Light & Dark Mode*), serta navigasi statis maupun dinamis.

---

## Identitas Mahasiswa

| Keterangan | Detail |
| :--- | :--- |
| **Nama Lengkap** | MARZHANDA EKA DYANITA |
| **NIM** | 1482300089 |
| **Program Studi** | S1 Sistem dan Teknologi Informasi |
| **Mata Kuliah** | Pengembangan Aplikasi Bergerak (ETS) |

---

## Implementasi Komponen & Fitur

Seluruh kriteria penilaian utama dan fitur kreativitas telah diimplementasikan ke dalam struktur aplikasi:

| No | Komponen | Implementasi pada Proyek | Lokasi File |
| :-: | :--- | :--- | :--- |
| 1 | **Image (Local & Network)** | `Image.asset` untuk foto profil lokal (`profile.jpg`) dan `Image.network` untuk thumbnail proyek dengan `errorBuilder` | `home_screen.dart`, `profile_detail_screen.dart`, `project_detail_screen.dart` |
| 2 | **Icon** | Penggunaan Material Icons (`Icons.badge`, `Icons.school`, `Icons.history_edu`, `Icons.grid_view_rounded`, dll.) | Seluruh file di `lib/screens/` |
| 3 | **Font** | Konfigurasi *custom font* **Poppins** (`Regular` & `Bold`) secara global pada `ThemeData` | `pubspec.yaml`, `main.dart` |
| 4 | **Stateful Widget** | Pengelolaan perubahan tema (*Dark/Light Mode*), filter kategori proyek (`ChoiceChip`), dan tombol apresiasi (*Like counter*) | `main.dart`, `home_screen.dart` |
| 5 | **Stateless Widget** | Halaman tampilan statis untuk rincian biodata dan detail proyek | `profile_detail_screen.dart`, `project_detail_screen.dart` |
| 6 | **Hero Animation** | Transisi animasi halus pada foto profil (`profile-hero`) dan gambar kartu proyek (`project-${project.id}`) antarhalaman | `home_screen.dart`, `profile_detail_screen.dart`, `project_detail_screen.dart` |
| 7 | **ListView** | `ListView.builder` untuk daftar riwayat pendidikan/pengalaman dan rincian biodata | `home_screen.dart`, `profile_detail_screen.dart` |
| 8 | **GridView** | `GridView.builder` (2 kolom) untuk galeri kartu proyek portofolio | `home_screen.dart` |
| 9 | **Button Widget** | Kombinasi `FilledButton.icon`, `ElevatedButton.icon`, `OutlinedButton.icon`, dan `IconButton` | `home_screen.dart`, `profile_detail_screen.dart`, `project_detail_screen.dart` |
| 10 | **Navigation** | Perpindahan layar menggunakan `Navigator.pushNamed` dan `Navigator.pop` | Seluruh file di `lib/screens/` |
| 11 | **Routename** | Definisi rute statis `/` (Beranda) dan `/about` (Detail Biodata) | `app_routes.dart`, `main.dart` |
| 12 | **Routing Dynamic** | Penanganan rute `/project-detail` melalui `onGenerateRoute` dengan pengiriman objek `ProjectModel` via `settings.arguments` | `app_routes.dart`, `project_model.dart` |
| + | **Fitur Kreativitas** | Switch *Dark/Light Mode*, kartu profil bergradasi, filter kategori interaktif, dan *Modal Bottom Sheet* kontak | `main.dart`, `home_screen.dart` |

---

## Struktur Direktori

```text
portofolio_marzhanda/
├── assets/
│   ├── fonts/
│   │   ├── Poppins-Bold.ttf
│   │   └── Poppins-Regular.ttf
│   └── images/
│       └── profile.jpg
├── lib/
│   ├── model/
│   │   └── project_model.dart
│   ├── routes/
│   │   └── app_routes.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── profile_detail_screen.dart
│   │   └── project_detail_screen.dart
│   └── main.dart
└── pubspec.yaml
```

## Persyaratan

- Flutter SDK yang memenuhi batas versi pada `pubspec.yaml` (`^3.14.2`).
- Peramban (web browser) modern seperti Microsoft Edge atau Google Chrome (tanpa perlu emulator Android/iOS).

Periksa instalasi Flutter dengan:

```bash
flutter doctor
```
## Menjalankan Aplikasi (Web-Based)

### 1. Clone repositori, lalu masuk ke direktori proyek:

```bash
git clone https://github.com/rulshrm/portofolio_marzhanda.git
cd portofolio_marzhanda
```

### 2. Unduh seluruh dependensi proyek:

```bash
flutter pub get
```

### 3. Jalankan aplikasi pada browser:

- Microsoft Edge

```bash
flutter run -d edge
```

- Google Chrome

```bash
flutter run -d chrome
```

- Menggunakan Web Server lokal (akses manual melalui URL localhost di browser apa pun):

```bash
flutter run -d web-server
```
