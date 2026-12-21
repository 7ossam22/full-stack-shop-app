import 'package:shop/model/model_serializer/model_factory.dart';

class ProductModel implements IJsonSerializable {
  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryIds,
    this.imageUrl,
    this.rating = 0,
  });

  final String id;

  final String name;

  final String description;

  final double price;

  /// A product can belong to more than one category.
  final List<String> categoryIds;

  /// An http(s) address from the API, or an asset path for the stub's photos.
  final String? imageUrl;

  /// Out of 5.
  final double rating;

  bool isIn(String categoryId) => categoryIds.contains(categoryId);

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'categoryIds': categoryIds,
    'imageUrl': imageUrl,
    'rating': rating,
  };
}

class ProductModelFactory implements IModelFactory<ProductModel> {
  const ProductModelFactory();

  @override
  ProductModel fromJson(Map<String, dynamic> jsonMap) {
    final List<dynamic> categoryIds =
        (jsonMap['categoryIds'] as List<dynamic>?) ?? const <dynamic>[];
    return ProductModel(
      id: '${jsonMap['id'] ?? ''}',
      name: (jsonMap['name'] ?? '') as String,
      description: (jsonMap['description'] ?? '') as String,
      price: (jsonMap['price'] as num?)?.toDouble() ?? 0,
      categoryIds: categoryIds
          .map<String>((dynamic id) => '$id')
          .toList(growable: false),
      imageUrl: jsonMap['imageUrl'] as String?,
      rating: (jsonMap['rating'] as num?)?.toDouble() ?? 0,
    );
  }
}
