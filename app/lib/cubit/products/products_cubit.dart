import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injector/injector.dart';
import 'package:shop/data/interface/product/product.dart';
import 'package:shop/model/product/product_model.dart';

import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(const ProductsInitial());

  IProduct get _product => Injector.appInstance.get<IProduct>();

  int _requestSeq = 0;

  Future<void> load({String? categoryId}) async {
    final int seq = ++_requestSeq;
    emit(ProductsLoading(categoryId: categoryId));
    try {
      final List<ProductModel> products = await _product.getProducts(
        categoryId: categoryId,
      );
      if (seq != _requestSeq || isClosed) return;
      emit(ProductsLoaded(categoryId: categoryId, products: products));
    } catch (_) {
      if (seq != _requestSeq || isClosed) return;
      emit(
        ProductsError(
          categoryId: categoryId,
          message: 'Could not load the products.',
        ),
      );
    }
  }

  /// Picks a category; picking the one already picked goes back to all.
  Future<void> selectCategory(String? categoryId) {
    final String? next = categoryId == state.categoryId ? null : categoryId;
    return load(categoryId: next);
  }

  Future<void> retry() => load(categoryId: state.categoryId);
}
