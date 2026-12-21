import 'package:material_ui/material_ui.dart';

import '../../../common/theme/theme/theme.dart';
import '../../../model/category/category_model.dart';

/// How each category looks: its icon, and its colour from the theme's accents.
class CategoryVisuals {
  CategoryVisuals(List<CategoryModel> categories)
    : _byId = <String, CategoryModel>{
        for (final CategoryModel c in categories) c.id: c,
      },
      _indexById = <String, int>{
        for (int i = 0; i < categories.length; i++) categories[i].id: i,
      };

  final Map<String, CategoryModel> _byId;
  final Map<String, int> _indexById;

  static const Map<String, IconData> _icons = <String, IconData>{
    'electronics': Icons.devices_other_rounded,
    'home': Icons.chair_rounded,
    'fashion': Icons.checkroom_rounded,
    'sports': Icons.sports_tennis_rounded,
    'gaming': Icons.sports_esports_rounded,
    'books': Icons.menu_book_rounded,
  };

  static IconData iconFor(String categoryId) =>
      _icons[categoryId] ?? Icons.category_rounded;

  String? nameOf(String categoryId) => _byId[categoryId]?.name;

  Color accentOf(MainTheme theme, String categoryId) =>
      theme.accentAt(_indexById[categoryId] ?? 0);
}
