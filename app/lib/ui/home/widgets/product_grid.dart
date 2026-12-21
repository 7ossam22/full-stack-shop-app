import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show SliverConstraints;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/animation/fade_slide_in.dart';
import '../../../common/components/errors/no_data_found.dart';
import '../../../common/components/loading/skeleton_box.dart';
import '../../../common/theme/app_dimens.dart';
import '../../../common/theme/theme/theme_context_extension.dart';
import '../../../cubit/categories/categories_cubit.dart';
import '../../../cubit/categories/categories_state.dart';
import '../../../cubit/products/products_cubit.dart';
import '../../../cubit/products/products_state.dart';
import '../../../model/category/category_model.dart';
import '../../../model/product/product_model.dart';
import 'category_visuals.dart';
import 'product_card.dart';

/// The products, as a grid that adds columns as the screen widens.
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductsState state = context.watch<ProductsCubit>().state;
    final CategoriesState categories = context.watch<CategoriesCubit>().state;
    final CategoryVisuals visuals = CategoryVisuals(
      categories is CategoriesLoaded
          ? categories.categories
          : const <CategoryModel>[],
    );
    return switch (state) {
      ProductsLoaded(:final List<ProductModel> products)
          when products.isEmpty =>
        const SliverToBoxAdapter(
          child: NoDataFound(
            title: 'Nothing here yet',
            message: 'There are no products in this category for now.',
          ),
        ),
      ProductsLoaded(:final List<ProductModel> products) => _Grid(
        itemCount: products.length,
        itemBuilder: (BuildContext context, int index) => FadeSlideIn(
          key: ValueKey<String>(
            '${state.categoryId ?? 'all'}-${products[index].id}',
          ),
          index: index,
          child: ProductCard(product: products[index], visuals: visuals),
        ),
      ),
      ProductsError(:final String message) => SliverToBoxAdapter(
        child: NoDataFound(
          title: message,
          message: 'Check the connection, then try again.',
          icon: Icons.cloud_off_rounded,
          onRetry: () => context.read<ProductsCubit>().retry(),
        ),
      ),
      _ => _Grid(
        itemCount: 8,
        itemBuilder: (BuildContext context, int index) => const _SkeletonCard(),
      ),
    };
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.itemCount, required this.itemBuilder});

  final int itemCount;
  final NullableIndexedWidgetBuilder itemBuilder;

  static const double _spacing = 18;
  static const double _minCardWidth = 220;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (BuildContext context, SliverConstraints constraints) {
        final double width = constraints.crossAxisExtent;
        final int columns = math.max(
          2,
          ((width + _spacing) / (_minCardWidth + _spacing)).floor(),
        );
        final double cardWidth = (width - _spacing * (columns - 1)) / columns;
        return SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: _spacing,
            crossAxisSpacing: _spacing,
            mainAxisExtent: ProductCard.heightFor(cardWidth),
          ),
          delegate: SliverChildBuilderDelegate(
            itemBuilder,
            childCount: itemCount,
          ),
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(Dimens.cardBorderRadius),
        border: Border.all(color: theme.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: SkeletonBox(radius: Dimens.defaultBorderRadius),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(14, 6, 14, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SkeletonBox(width: 70, height: 16, radius: 99),
                SizedBox(height: 12),
                SkeletonBox(width: 140, height: 14),
                SizedBox(height: 8),
                SkeletonBox(width: 100, height: 12),
                SizedBox(height: 18),
                SkeletonBox(width: 80, height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
