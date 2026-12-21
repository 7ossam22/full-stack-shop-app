import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/theme/theme/theme_context_extension.dart';
import '../../../cubit/categories/categories_cubit.dart';
import '../../../cubit/categories/categories_state.dart';
import '../../../cubit/products/products_cubit.dart';
import '../../../cubit/products/products_state.dart';
import 'category_visuals.dart';
import 'section_title.dart';

/// "All products" or the picked category's name, with how many are shown.
class ProductsHeader extends StatelessWidget {
  const ProductsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductsState products = context.watch<ProductsCubit>().state;
    final CategoriesState categories = context.watch<CategoriesCubit>().state;
    final String? categoryId = products.categoryId;
    final String title = categoryId == null
        ? 'All products'
        : (categories is CategoriesLoaded
                  ? CategoryVisuals(categories.categories).nameOf(categoryId)
                  : null) ??
              'Products';
    final int? count = products is ProductsLoaded
        ? products.products.length
        : null;
    return SectionTitle(
      title: title,
      trailing: count == null ? null : _CountPill(count: count),
    );
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.primarySoft,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        count == 1 ? '1 item' : '$count items',
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: theme.primary,
        ),
      ),
    );
  }
}
