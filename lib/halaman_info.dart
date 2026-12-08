import 'package:material_ui/material_ui.dart';

class HalamanInfo extends StatelessWidget {
  const HalamanInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang')),
      body: ListView(
        children: [
          SizedBox(
            height: 190,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: 12,
                  bottom: -16,
                  child: Icon(
                    Icons.travel_explore,
                    size: 150,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Text('Jelajah Sumut', style: teks.headlineMedium),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Panduan ringkas untuk mengenal destinasi alam, budaya, dan '
              'sejarah di Sumatera Utara. Pilih kartu pada tab Jelajah untuk '
              'melihat informasi lokasi, kategori, deskripsi, dan tiket.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.map_outlined),
            title: Text('Cakupan'),
            subtitle: Text('Berbagai kabupaten dan kota di Sumatera Utara'),
          ),
          const ListTile(
            leading: Icon(Icons.devices_outlined),
            title: Text('Tampilan responsif'),
            subtitle: Text('Dirancang untuk ponsel, tablet, dan layar lebar'),
          ),
        ],
      ),
    );
  }
}
