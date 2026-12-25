# Pokémon Explorer

Pokémon Explorer adalah aplikasi Flutter sederhana untuk menjelajahi daftar Pokémon dari PokeAPI. Aplikasi menampilkan nama, nomor ID, dan URL detail setiap Pokémon, dengan dukungan muat otomatis saat daftar digulir ke bawah serta penyimpanan URL ke clipboard.

## Fitur Utama

- Menampilkan daftar Pokémon dalam kartu yang mudah dibaca.
- Memuat data 20 Pokémon per halaman dari PokeAPI.
- Memuat halaman berikutnya secara otomatis melalui infinite scrolling.
- Mendukung tarik untuk menyegarkan (pull to refresh).
- Menampilkan indikator loading, status data yang telah dimuat, dan pesan error.
- Menyalin URL detail Pokémon dan menampilkan notifikasi konfirmasi.
- Menggunakan Material 3 dengan tampilan responsif dan konsisten.

## Teknologi

| Komponen | Teknologi |
| --- | --- |
| Framework | Flutter |
| Bahasa | Dart |
| HTTP client | Package `http` |
| Data source | [PokeAPI](https://pokeapi.co/) |
| Desain UI | Material 3 |

## Persyaratan

- Flutter SDK dengan dukungan Dart sesuai constraint pada `pubspec.yaml`
- Dart SDK `^3.13.7`
- Android Studio, VS Code, atau editor lain dengan ekstensi Flutter
- Emulator atau perangkat fisik
- Koneksi internet untuk mengambil data PokeAPI

## Instalasi dan Menjalankan

1. Clone repository dan masuk ke folder proyek:

```bash
git clone <repository-url>
cd pokemon_explorer
```

2. Pasang dependency:

```bash
flutter pub get
```

3. Jalankan aplikasi:

```bash
flutter run
```

Untuk menjalankan pada target tertentu:

```bash
flutter run -d chrome
flutter run -d windows
flutter run -d android
```

## Struktur Direktori

```text
lib/
├── main.dart                 # Entry point dan konfigurasi MaterialApp
├── models/
│   └── pokemon.dart          # Model Pokemon dan PokemonPage
├── services/
│   └── pokemon_api.dart      # Komunikasi HTTP dengan PokeAPI
├── screens/
│   └── pokemon_list_page.dart # State, loading, refresh, dan daftar
└── widgets/
    └── pokemon_card.dart     # Tampilan kartu Pokémon

test/
└── widget_test.dart          # Widget test Flutter
```

## Alur Aplikasi

1. `main.dart` memanggil `runApp()` dan membuat `PokemonExplorerApp`.
2. `PokemonListPage` memuat URL halaman pertama saat `initState()` dijalankan.
3. `PokemonApi.fetchPage()` mengirim HTTP GET menggunakan package `http`.
4. Response JSON dikonversi menjadi `PokemonPage` dan daftar objek `Pokemon`.
5. `PokemonListPage` menyimpan daftar ke `_pokemons` dan memperbarui tampilan melalui `setState()`.
6. Saat pengguna mendekati bagian bawah layar, aplikasi memanggil URL `next` untuk memuat halaman berikutnya.
7. `PokemonCard` menampilkan data, sedangkan callback salin menyalin `detailUrl` melalui `Clipboard`.

Endpoint halaman pertama:

```text
https://pokeapi.co/api/v2/pokemon/?limit=20&offset=0
```

Tidak diperlukan API key untuk menggunakan PokeAPI pada aplikasi ini.

## State dan Navigasi

Proyek saat ini menggunakan state lokal pada `PokemonListPage` sebagai `StatefulWidget`. Ada dua proses loading yang dibedakan:

- `_isLoading`: proses pemuatan awal atau penyegaran daftar.
- `_isLoadingMore`: proses pemuatan halaman tambahan saat infinite scrolling.

Tampilan menentukan sumber informasi yang ditampilkan berdasarkan `_pokemons`, `_errorMessage`, `_isLoading`, dan `_isLoadingMore`. Aplikasi saat ini belum memiliki navigasi ke halaman detail; URL detail hanya ditampilkan dan dapat disalin.

## Quality Check

Format dan analisis kode:

```bash
dart format .
flutter analyze
```

Menjalankan widget test:

```bash
flutter test
```

## Kontribusi

Kontribusi dapat dilakukan dengan membuat branch baru, menerapkan perubahan yang terukur, menjalankan `flutter analyze` dan `flutter test`, lalu membuka pull request.

## Lisensi

Tambahkan informasi lisensi proyek di sini jika repository akan didistribusikan secara publik.
