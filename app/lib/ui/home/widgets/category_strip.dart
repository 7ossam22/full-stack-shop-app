import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/components/loading/skeleton_box.dart';
import '../../../common/theme/app_dimens.dart';
import '../../../common/theme/theme/theme_context_extension.dart';
import '../../../cubit/categories/categories_cubit.dart';
import '../../../cubit/categories/categories_state.dart';
import '../../../cubit/products/products_cubit.dart';
import '../../../model/category/category_model.dart';
import 'category_card.dart';
import 'category_visuals.dart';

/// The row of categories; picking one filters the products below.
class CategoryStrip extends StatelessWidget {
  const CategoryStrip({super.key, required this.horizontalPadding});

  final double horizontalPadding;

  static const double height = 120;

  @override
  Widget build(BuildContext context) {
    final CategoriesState state = context.watch<CategoriesCubit>().state;
    return SizedBox(
      height: height,
      child: switch (state) {
        CategoriesLoaded(:final List<CategoryModel> categories) => _Loaded(
          categories: categories,
          horizontalPadding: horizontalPadding,
        ),
        CategoriesError(:final String message) => _Failed(
          message: message,
          horizontalPadding: horizontalPadding,
        ),
        _ => _Loading(horizontalPadding: horizontalPadding),
      },
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.categories, required this.horizontalPadding});

  final List<CategoryModel> categories;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final String? selectedId = context.select<ProductsCubit, String?>(
      (ProductsCubit cubit) => cubit.state.categoryId,
    );
    final ProductsCubit products = context.read<ProductsCubit>();
    final theme = context.theme;
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      itemCount: categories.length + 1,
      separatorBuilder: (_, _) => const SizedBox(width: 12),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return CategoryCard(
            label: 'All',
            caption: 'Everything',
            icon: Icons.grid_view_rounded,
            accent: theme.primary,
            selected: selectedId == null,
            onTap: () => products.selectCategory(null),
          );
        }
        final CategoryModel category = categories[index - 1];
        return CategoryCard(
          label: category.name,
          caption: category.productCount == 1
              ? '1 item'
              : '${category.productCount} items',
          icon: CategoryVisuals.iconFor(category.id),
          accent: theme.accentAt(index - 1),
          selected: selectedId == category.id,
          onTap: () => products.selectCategory(category.id),
        );
      },
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading({required this.horizontalPadding});

  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(width: 12),
      itemBuilder: (_, _) => const SkeletonBox(
        width: CategoryCard.width,
        radius: Dimens.cardBorderRadius,
      ),
    );
  }
}

class _Failed extends StatelessWidget {
  const _Failed({required this.message, required this.horizontalPadding});

  final String message;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(Dimens.cardBorderRadius),
          border: Border.all(color: theme.border),
        ),
        child: Row(
          children: <Widget>[
            Icon(Icons.cloud_off_rounded, color: theme.error),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: theme.textBody, fontSize: 14),
              ),
            ),
            TextButton(
              onPressed: () => context.read<CategoriesCubit>().load(),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
