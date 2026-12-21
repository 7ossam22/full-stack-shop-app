import 'package:shop/data/interface/product/product.dart';
import 'package:shop/model/product/product_model.dart';

/// The real products, from your Express API: yours to write as the course
/// goes. Start the app with --dart-define=USE_STUB=false to use it.
class ProductProvider implements IProduct {
  @override
  Future<List<ProductModel>> getProducts({String? categoryId}) {
    throw UnimplementedError('ProductProvider.getProducts');
  }
}
