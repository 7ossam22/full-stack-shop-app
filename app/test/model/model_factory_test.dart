import 'package:flutter_test/flutter_test.dart';
import 'package:shop/model/category/category_model.dart';
import 'package:shop/model/product/product_model.dart';

/// The JSON shapes the real API is expected to send.
void main() {
  test('a product reads numeric ids and several categories', () {
    final ProductModel product = const ProductModelFactory().fromJson(
      <String, dynamic>{
        'id': 7,
        'name': 'Smart Watch',
        'description': 'Tracks your runs',
        'price': 7450,
        'categoryIds': <dynamic>[1, 'sports'],
        'imageUrl': 'http://localhost:3000/images/watch.jpg',
        'rating': 4.5,
      },
    );
    expect(product.id, '7');
    expect(product.price, 7450.0);
    expect(product.categoryIds, <String>['1', 'sports']);
    expect(product.isIn('sports'), isTrue);
    expect(product.isIn('books'), isFalse);
  });

  test('a product with missing fields still reads safely', () {
    final ProductModel product = const ProductModelFactory().fromJson(
      <String, dynamic>{'id': 'p1', 'name': 'Mug'},
    );
    expect(product.categoryIds, isEmpty);
    expect(product.price, 0);
    expect(product.imageUrl, isNull);
  });

  test('a category round-trips through JSON', () {
    const CategoryModel category = CategoryModel(
      id: 'home',
      name: 'Home & Kitchen',
      productCount: 5,
    );
    final CategoryModel back = const CategoryModelFactory().fromJson(
      category.toJson(),
    );
    expect(back.id, 'home');
    expect(back.name, 'Home & Kitchen');
    expect(back.productCount, 5);
  });
}
