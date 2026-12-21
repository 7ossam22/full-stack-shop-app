import 'package:shop/data/interface/category/category.dart';
import 'package:shop/data/stub/catalogue/catalogue.dart';
import 'package:shop/model/category/category_model.dart';
import 'package:shop/model/product/product_model.dart';
import 'package:shop/utils/const/app_const.dart';

class CategoryStub implements ICategory {
  @override
  Future<List<CategoryModel>> getCategories() async {
    await Future<void>.delayed(AppConst.subFunctionsDelay);
    return StubCatalogue.categories
        .map(
          (CategoryModel category) => CategoryModel(
            id: category.id,
            name: category.name,
            productCount: StubCatalogue.products
                .where((ProductModel p) => p.isIn(category.id))
                .length,
          ),
        )
        .toList(growable: false);
  }
}
