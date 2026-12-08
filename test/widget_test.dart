import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisata_sumut/halaman_detail.dart';
import 'package:wisata_sumut/main.dart';

void main() {
  testWidgets('membuka detail destinasi dari daftar', (tester) async {
    await tester.pumpWidget(const WisataSumutApp());
    expect(find.text('Danau Toba'), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text('Kabupaten Toba'), findsOneWidget);
    expect(find.text('Tentang destinasi'), findsOneWidget);
  });

  testWidgets('menampilkan halaman tidak ditemukan tanpa destinasi', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpWidget(
      const MaterialApp(home: HalamanDetail(destinasi: null)),
    );
    expect(find.text('Destinasi tidak ditemukan'), findsOneWidget);
    expect(
      find.text('Maaf, destinasi yang dicari tidak tersedia.'),
      findsOneWidget,
    );
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('mengganti NavigationBar menjadi NavigationRail di layar lebar', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WisataSumutApp());
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
  });
}
