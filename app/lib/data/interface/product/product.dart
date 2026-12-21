import 'package:shop/model/product/product_model.dart';

abstract class IProduct {
  /// The shop's products. With [categoryId], only the ones in that category;
  /// a product in several categories shows up under each of them.
  Future<List<ProductModel>> getProducts({String? categoryId});
}
