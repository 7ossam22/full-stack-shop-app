import 'package:flutter_test/flutter_test.dart';
import 'package:shop/cubit/products/products_cubit.dart';
import 'package:shop/cubit/products/products_state.dart';
import 'package:shop/model/product/product_model.dart';
import 'package:shop/utils/dependency_injection/di.dart';

void main() {
  late ProductsCubit cubit;

  setUp(() async {
    await registerDependencies(stubOverride: true);
    cubit = ProductsCubit();
  });

  tearDown(() => cubit.close());

  List<String> names() => (cubit.state as ProductsLoaded).products
      .map((ProductModel p) => p.name)
      .toList();

  test('loads every product when no category is picked', () async {
    await cubit.load();
    expect(cubit.state, isA<ProductsLoaded>());
    expect(cubit.state.categoryId, isNull);
    expect(names(), hasLength(15));
  });

  test('a product in several categories shows up in each of them', () async {
    await cubit.selectCategory('sports');
    expect(cubit.state.categoryId, 'sports');
    expect(names(), contains('Smart Watch'));

    await cubit.selectCategory('fashion');
    expect(names(), contains('Smart Watch'));

    await cubit.selectCategory('electronics');
    expect(names(), contains('Smart Watch'));
  });

  test('picking the same category again goes back to all products', () async {
    await cubit.selectCategory('gaming');
    expect(names(), hasLength(3));

    await cubit.selectCategory('gaming');
    expect(cubit.state.categoryId, isNull);
    expect(names(), hasLength(15));
  });

  test(
    'only the latest request lands when categories change quickly',
    () async {
      final Future<void> first = cubit.selectCategory('books');
      final Future<void> second = cubit.selectCategory('home');
      await Future.wait(<Future<void>>[first, second]);
      expect(cubit.state.categoryId, 'home');
      expect(names(), hasLength(5));
    },
  );
}
