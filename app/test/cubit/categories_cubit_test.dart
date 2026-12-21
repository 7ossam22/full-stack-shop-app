import 'package:flutter_test/flutter_test.dart';
import 'package:shop/cubit/categories/categories_cubit.dart';
import 'package:shop/cubit/categories/categories_state.dart';
import 'package:shop/model/category/category_model.dart';
import 'package:shop/utils/dependency_injection/di.dart';

void main() {
  setUp(() => registerDependencies(stubOverride: true));

  test('loads the six categories with how many products each holds', () async {
    final CategoriesCubit cubit = CategoriesCubit();
    addTearDown(cubit.close);

    await cubit.load();

    final CategoriesState state = cubit.state;
    expect(state, isA<CategoriesLoaded>());
    final Map<String, int> counts = <String, int>{
      for (final CategoryModel c in (state as CategoriesLoaded).categories)
        c.id: c.productCount,
    };
    expect(counts, <String, int>{
      'electronics': 6,
      'home': 5,
      'fashion': 5,
      'sports': 5,
      'gaming': 3,
      'books': 1,
    });
  });
}
