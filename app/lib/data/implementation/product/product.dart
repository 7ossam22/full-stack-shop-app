import 'package:injector/injector.dart';
import 'package:shop/config/env/env.dart';
import 'package:shop/data/implementation/client/dio.dart';
import 'package:shop/data/interface/product/product.dart';
import 'package:shop/model/model_serializer/model_factory.dart';
import 'package:shop/model/product/product_model.dart';

/// The real products, from your Express API: yours to write as the course
/// goes. Start the app with --dart-define=USE_STUB=false to use it.
class ProductProvider implements IProduct {
  final _client = DioClient();
  final productFactory = Injector.appInstance
      .get<IModelFactory<ProductModel>>();
  @override
  Future<List<ProductModel>> getProducts({String? categoryId}) async {
    try {
      final res = await _client.get(
        '${Env.baseUrl}/products',
        queryParameters: {"categoryId": ?categoryId},
      );
      return res.data
              ?.map<ProductModel>((p) => productFactory.fromJson(p))
              .toList() ??
          [];
    } catch (err) {
      print(err.toString());
      return [];
    }
  }
}
