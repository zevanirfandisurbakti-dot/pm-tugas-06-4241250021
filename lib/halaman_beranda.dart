import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'data.dart';

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajah Sumatera Utara'),
        actions: [
          IconButton(
            tooltip: 'Tentang aplikasi',
            onPressed: () => context.go('/info'),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: _Sambutan(),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final lebar = constraints.crossAxisExtent;
                final kolom = switch (lebar) {
                  < 600 => 2,
                  < 900 => 3,
                  _ => 4,
                };
                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: kolom,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.88,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        KartuDestinasi(destinasi: destinasiWisata[index]),
                    childCount: destinasiWisata.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Sambutan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: warna.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Temukan pesona Sumatera Utara',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  'Pilih destinasi dan rencanakan petualanganmu.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Icon(Icons.travel_explore, size: 40, color: warna.onPrimaryContainer),
        ],
      ),
    );
  }
}

class KartuDestinasi extends StatelessWidget {
  const KartuDestinasi({super.key, required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/destinasi/${destinasi.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColoredBox(
                    color: destinasi.warna.withValues(alpha: 0.16),
                    child: Icon(
                      destinasi.ikon,
                      size: 58,
                      color: destinasi.warna,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(destinasi.kategori),
                      backgroundColor: Colors.white.withValues(alpha: 0.92),
                      labelStyle: teks.labelSmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destinasi.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: teks.titleSmall,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    destinasi.kabupaten,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: teks.bodySmall,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    destinasi.tiket,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: teks.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
