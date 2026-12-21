import 'package:injector/injector.dart';
import 'package:shop/config/env/env.dart';
import 'package:shop/data/implementation/category/category.dart';
import 'package:shop/data/implementation/product/product.dart';
import 'package:shop/data/interface/category/category.dart';
import 'package:shop/data/interface/product/product.dart';
import 'package:shop/data/stub/category/category.dart';
import 'package:shop/data/stub/product/product.dart';
import 'package:shop/model/category/category_model.dart';
import 'package:shop/model/model_serializer/model_factory.dart';
import 'package:shop/model/product/product_model.dart';

Future<void> registerDependencies({bool stubOverride = false}) async {
  final Injector injector = Injector.appInstance;
  injector.clearAll();

  /// register services
  _registerDependenciesStubAndProvider<ICategory>(
    stub: () => CategoryStub(),
    provider: () => CategoryProvider(),
    stubOverride: stubOverride,
  );
  _registerDependenciesStubAndProvider<IProduct>(
    stub: () => ProductStub(),
    provider: () => ProductProvider(),
    stubOverride: stubOverride,
  );

  /// register models
  _registerModel<CategoryModel>(() => const CategoryModelFactory());
  _registerModel<ProductModel>(() => const ProductModelFactory());
}

void _registerDependenciesStubAndProvider<T>({
  required T Function() stub,
  required T Function() provider,
  Factory<T> Function(T Function())? withFactory,
  bool stubOverride = false,
}) {
  final factoryFn = withFactory ?? Factory.singleton;
  Injector.appInstance.register<T>(
    (stubOverride || Env.useStub) ? factoryFn(stub) : factoryFn(provider),
  );
}

void _registerModel<T extends IJsonSerializable>(
  IModelFactory<T> Function() factory,
) => Injector.appInstance.registerSingleton<IModelFactory<T>>(factory);
