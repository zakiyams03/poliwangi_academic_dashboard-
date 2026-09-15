
import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_3/modul_03_app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build aplikasi utama
    await tester.pumpWidget(const Modul03App());

    // Memastikan widget dapat di-render tanpa error
    expect(find.byType(Modul03App), findsOneWidget);
  });
}