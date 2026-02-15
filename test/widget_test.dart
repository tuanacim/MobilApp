import 'package:flutter_test/flutter_test.dart';
import 'package:mini_catalog_app/main.dart';

void main() {
  testWidgets('App renders successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogApp());
    expect(find.text('Mini Catalog'), findsOneWidget);
  });
}
