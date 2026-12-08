# Jelajah Sumut

Aplikasi panduan destinasi wisata Sumatera Utara berbasis Flutter.

## Identitas

- Nama: **[isi nama mahasiswa]**
- NIM: **4241250021** (disesuaikan dengan nama folder workspace; verifikasi sebelum dikumpulkan)
- Mata kuliah: Pemrograman Mobile
- Pertemuan: 6

## Menjalankan aplikasi

```sh
flutter pub get
flutter run
```

Jalankan pemeriksaan dengan `flutter analyze` dan `flutter test`.

## Fitur

- Enam destinasi dengan informasi kategori, lokasi, deskripsi, dan tiket.
- Grid adaptif: dua kolom untuk layar di bawah 600 dp, tiga kolom mulai 600 dp, dan empat kolom mulai 900 dp.
- Detail menggunakan orientasi vertikal pada layar sempit dan dua panel mulai 700 dp.
- Navigasi bawah pada lebar di bawah 840 dp dan navigation rail pada layar lebih lebar.
- Rute detail memakai parameter ID; ID yang tidak dikenal menampilkan keadaan tidak ditemukan.

## Penjelasan desain responsif (150–200 kata)

Jelajah Sumut menyesuaikan susunan konten berdasarkan ruang yang tersedia, bukan mengunci tampilan pada ukuran perangkat tertentu. Halaman daftar memakai SliverLayoutBuilder untuk menghitung lebar area grid. Pada layar di bawah 600 dp, dua kartu ditampilkan per baris agar teks dan ikon tetap terbaca. Ruang 600–899 dp menggunakan tiga kolom, sedangkan layar mulai 900 dp menggunakan empat kolom. Kartu membatasi judul dan lokasi menjadi satu baris dengan ellipsis sehingga nama panjang tidak mendorong elemen lain keluar layar.

Halaman detail memakai LayoutBuilder. Di bawah 700 dp, ilustrasi dan informasi disusun vertikal dalam daftar yang dapat digulir. Mulai 700 dp, keduanya tampil berdampingan dengan area informasi yang tetap dapat digulir. Pada lebar kurang dari 840 dp, navigasi menggunakan NavigationBar di bagian bawah; layar yang lebih luas menggunakan NavigationRail di sisi kiri agar ruang horizontal dimanfaatkan. Konten dekoratif menggunakan Stack tanpa menutupi informasi utama. LayoutBuilder, Expanded, batas baris, dan scrolling membantu mencegah overflow ketika ukuran layar berubah. Ambang lebar dipilih agar transisi antartata letak tidak terlalu rapat dan masih nyaman untuk ponsel maupun tablet.

## Bukti tampilan

Ambil empat screenshot dari emulator/perangkat setelah aplikasi dijalankan, lalu simpan sebagai:

- `screenshots/phone-daftar.png`
- `screenshots/phone-detail.png`
- `screenshots/tablet-daftar.png`
- `screenshots/tablet-detail.png`

Screenshot belum dibuat dari workspace ini.

## Penggunaan AI

Implementasi awal aplikasi, susunan antarmuka, dan pengujian widget dibuat dengan bantuan AI. Mahasiswa perlu meninjau kode, menjalankan aplikasi dan pengujian, mengisi identitas dengan benar, serta mengambil screenshot sendiri sebelum mengumpulkan tugas.
