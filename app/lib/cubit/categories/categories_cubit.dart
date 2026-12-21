import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injector/injector.dart';
import 'package:shop/data/interface/category/category.dart';
import 'package:shop/model/category/category_model.dart';

import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(const CategoriesInitial());

  ICategory get _category => Injector.appInstance.get<ICategory>();

  Future<void> load() async {
    emit(const CategoriesLoading());
    try {
      final List<CategoryModel> categories = await _category.getCategories();
      if (isClosed) return;
      emit(CategoriesLoaded(categories: categories));
    } catch (_) {
      if (isClosed) return;
      emit(const CategoriesError(message: 'Could not load the categories.'));
    }
  }
}
