import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop/main.dart';
import 'package:shop/ui/home/widgets/category_card.dart';
import 'package:shop/ui/home/widgets/products_header.dart';
import 'package:shop/utils/dependency_injection/di.dart';

void main() {
  setUp(() => registerDependencies(stubOverride: true));

  Future<void> pumpHome(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    // The stub answers after half a second.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
  }

  /// The count beside the products' title (category cards show counts too).
  Finder headerCount(String text) => find.descendant(
    of: find.byType(ProductsHeader),
    matching: find.text(text),
  );

  Finder categoryCard(String label) => find.descendant(
    of: find.byType(CategoryCard),
    matching: find.text(label),
  );

  testWidgets('shows the categories and every product', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    expect(find.text('Shop by category'), findsOneWidget);
    expect(find.text('All products'), findsOneWidget);
    expect(headerCount('15 items'), findsOneWidget);
    expect(categoryCard('Gaming'), findsOneWidget);
    expect(find.text('Studio Headphones'), findsOneWidget);
  });

  testWidgets('tapping a category shows only its products', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tester.tap(categoryCard('Gaming'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(headerCount('3 items'), findsOneWidget);
    expect(find.text('Studio Headphones'), findsOneWidget);
    expect(find.text('Wireless Controller'), findsOneWidget);
    expect(find.text('Espresso Machine'), findsNothing);

    // Tapping it again brings everything back.
    await tester.tap(categoryCard('Gaming'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(headerCount('15 items'), findsOneWidget);
  });
}
