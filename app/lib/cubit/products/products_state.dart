import 'package:shop/model/product/product_model.dart';

sealed class ProductsState {
  const ProductsState({this.categoryId});

  /// The category picked in the strip; null means every product.
  final String? categoryId;
}

class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

class ProductsLoading extends ProductsState {
  const ProductsLoading({super.categoryId});
}

class ProductsLoaded extends ProductsState {
  const ProductsLoaded({super.categoryId, required this.products});

  final List<ProductModel> products;
}

class ProductsError extends ProductsState {
  const ProductsError({super.categoryId, required this.message});

  final String message;
}
