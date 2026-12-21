import 'package:shop/data/interface/product/product.dart';
import 'package:shop/data/stub/catalogue/catalogue.dart';
import 'package:shop/model/product/product_model.dart';
import 'package:shop/utils/const/app_const.dart';

class ProductStub implements IProduct {
  @override
  Future<List<ProductModel>> getProducts({String? categoryId}) async {
    await Future<void>.delayed(AppConst.subFunctionsDelay);
    if (categoryId == null) return StubCatalogue.products;
    return StubCatalogue.products
        .where((ProductModel p) => p.isIn(categoryId))
        .toList(growable: false);
  }
}
