import 'package:shop/model/model_serializer/model_factory.dart';

class CategoryModel implements IJsonSerializable {
  const CategoryModel({
    required this.id,
    required this.name,
    this.productCount = 0,
  });

  final String id;

  final String name;

  /// How many products sit in this category.
  final int productCount;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'productCount': productCount,
  };
}

class CategoryModelFactory implements IModelFactory<CategoryModel> {
  const CategoryModelFactory();

  @override
  CategoryModel fromJson(Map<String, dynamic> jsonMap) {
    return CategoryModel(
      id: '${jsonMap['id'] ?? ''}',
      name: (jsonMap['name'] ?? '') as String,
      productCount: (jsonMap['productCount'] as num?)?.toInt() ?? 0,
    );
  }
}
