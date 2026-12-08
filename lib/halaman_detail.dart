import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'data.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final tempat = destinasi;
    if (tempat == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi tidak ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off, size: 56),
                const SizedBox(height: 12),
                const Text('Maaf, destinasi yang dicari tidak tersedia.'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Kembali ke daftar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final teks = Theme.of(context).textTheme;
    final gambar = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(
            color: tempat.warna.withValues(alpha: 0.16),
            child: Icon(tempat.ikon, size: 120, color: tempat.warna),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Chip(
              label: Text(tempat.kategori),
              backgroundColor: Theme.of(context).colorScheme.surface,
            ),
          ),
        ],
      ),
    );
    final informasi = Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tempat.nama, style: teks.headlineMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 20),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  tempat.kabupaten,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: teks.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Tentang destinasi', style: teks.titleMedium),
          const SizedBox(height: 8),
          Text(tempat.deskripsi, style: teks.bodyLarge),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.confirmation_number_outlined),
              title: const Text('Informasi tiket'),
              subtitle: Text(tempat.tiket),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(tempat.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gambar),
                Expanded(child: SingleChildScrollView(child: informasi)),
              ],
            );
          }
          return ListView(children: [gambar, informasi]);
        },
      ),
    );
  }
}
