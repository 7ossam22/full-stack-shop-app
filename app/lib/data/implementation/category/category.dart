import 'package:injector/injector.dart';
import 'package:shop/config/env/env.dart';
import 'package:shop/data/implementation/client/dio.dart';
import 'package:shop/data/interface/category/category.dart';
import 'package:shop/model/category/category_model.dart';
import 'package:shop/model/model_serializer/model_factory.dart';

/// The real categories, from your Express API: yours to write as the course
/// goes. Start the app with --dart-define=USE_STUB=false to use it.
class CategoryProvider implements ICategory {
  final _client = DioClient();
  final _categoryFactory = Injector.appInstance.get<IModelFactory<CategoryModel>>();
  @override
  Future<List<CategoryModel>> getCategories() async{
    try{
      final res = await _client.get('${Env.baseUrl}/categories');
      return res.data?.map<CategoryModel>((c)=> _categoryFactory.fromJson(c)).toList() ??[];
    }catch(err){
      return [];
    }
  }
}
