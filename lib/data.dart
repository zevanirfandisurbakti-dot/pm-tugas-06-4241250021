import 'package:material_ui/material_ui.dart';

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupaten,
    required this.kategori,
    required this.deskripsi,
    required this.tiket,
    required this.ikon,
    required this.warna,
  });

  final String id;
  final String nama;
  final String kabupaten;
  final String kategori;
  final String deskripsi;
  final String tiket;
  final IconData ikon;
  final Color warna;
}

const destinasiWisata = <Destinasi>[
  Destinasi(
    id: 'danau-toba',
    nama: 'Danau Toba',
    kabupaten: 'Kabupaten Toba',
    kategori: 'Alam',
    deskripsi:
        'Danau vulkanik terbesar di Indonesia dengan Pulau Samosir di tengahnya. '
        'Nikmati panorama danau, budaya Batak, dan udara sejuk dari tepi kaldera.',
    tiket: 'Mulai Rp10.000',
    ikon: Icons.water,
    warna: Color(0xFF1976D2),
  ),
  Destinasi(
    id: 'bukit-lawang',
    nama: 'Bukit Lawang',
    kabupaten: 'Kabupaten Langkat',
    kategori: 'Petualangan',
    deskripsi:
        'Gerbang menuju Taman Nasional Gunung Leuser yang terkenal dengan '
        'hutan hujan tropis, aliran sungai, dan habitat orangutan Sumatera.',
    tiket: 'Mulai Rp50.000',
    ikon: Icons.forest,
    warna: Color(0xFF388E3C),
  ),
  Destinasi(
    id: 'berastagi',
    nama: 'Berastagi',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Pegunungan',
    deskripsi:
        'Kota dataran tinggi dengan udara sejuk, kebun buah, pasar lokal, '
        'serta pemandangan Gunung Sibayak dan Gunung Sinabung.',
    tiket: 'Gratis',
    ikon: Icons.landscape,
    warna: Color(0xFF558B2F),
  ),
  Destinasi(
    id: 'istana-maimun',
    nama: 'Istana Maimun',
    kabupaten: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Istana Kesultanan Deli dengan arsitektur Melayu, Islam, dan Eropa. '
        'Bangunan bersejarah ini menjadi salah satu ikon budaya Kota Medan.',
    tiket: 'Rp10.000',
    ikon: Icons.account_balance,
    warna: Color(0xFFFFA000),
  ),
  Destinasi(
    id: 'sipiso-piso',
    nama: 'Air Terjun Sipiso-piso',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Alam',
    deskripsi:
        'Air terjun setinggi sekitar 120 meter yang jatuh dari dinding kaldera '
        'dan menawarkan pemandangan ke arah Danau Toba.',
    tiket: 'Rp7.500',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF00897B),
  ),
  Destinasi(
    id: 'tjong-a-fie',
    nama: 'Tjong A Fie Mansion',
    kabupaten: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Rumah bersejarah saudagar Tjong A Fie yang memperlihatkan perpaduan '
        'arsitektur Tionghoa, Melayu, dan Eropa di pusat Kota Medan.',
    tiket: 'Rp35.000',
    ikon: Icons.museum,
    warna: Color(0xFF8D6E63),
  ),
];

Destinasi? cariDestinasi(String id) {
  for (final destinasi in destinasiWisata) {
    if (destinasi.id == id) return destinasi;
  }
  return null;
}
