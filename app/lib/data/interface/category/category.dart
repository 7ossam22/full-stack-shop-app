import 'package:shop/model/category/category_model.dart';

abstract class ICategory {
  /// Every category in the shop, each with how many products it holds.
  Future<List<CategoryModel>> getCategories();
}
