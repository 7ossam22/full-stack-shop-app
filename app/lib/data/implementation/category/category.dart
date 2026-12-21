import 'package:shop/data/interface/category/category.dart';
import 'package:shop/model/category/category_model.dart';

/// The real categories, from your Express API: yours to write as the course
/// goes. Start the app with --dart-define=USE_STUB=false to use it.
class CategoryProvider implements ICategory {
  @override
  Future<List<CategoryModel>> getCategories() {
    throw UnimplementedError('CategoryProvider.getCategories');
  }
}
