import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../common/theme/app_dimens.dart';
import '../../common/theme/theme/theme_context_extension.dart';
import '../../cubit/categories/categories_cubit.dart';
import '../../cubit/products/products_cubit.dart';
import 'widgets/category_strip.dart';
import 'widgets/home_header.dart';
import 'widgets/product_grid.dart';
import 'widgets/products_header.dart';
import 'widgets/promo_banner.dart';
import 'widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final CategoriesCubit _categoriesCubit;
  late final ProductsCubit _productsCubit;

  @override
  void initState() {
    super.initState();
    _categoriesCubit = CategoriesCubit()..load();
    _productsCubit = ProductsCubit()..load();
  }

  @override
  void dispose() {
    _categoriesCubit.close();
    _productsCubit.close();
    super.dispose();
  }

  Future<void> _refresh() => Future.wait(<Future<void>>[
    _categoriesCubit.load(),
    _productsCubit.retry(),
  ]);

  @override
  Widget build(BuildContext context) {
    final double pad = Dimens.pageHorizontalPadding(context);
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<CategoriesCubit>.value(value: _categoriesCubit),
        BlocProvider<ProductsCubit>.value(value: _productsCubit),
      ],
      child: Scaffold(
        backgroundColor: context.theme.background,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: context.theme.primary,
            onRefresh: _refresh,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: <Widget>[
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(pad, 20, pad, 0),
                  sliver: const SliverToBoxAdapter(child: HomeHeader()),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(pad, 22, pad, 0),
                  sliver: const SliverToBoxAdapter(child: PromoBanner()),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(pad, 30, pad, 14),
                  sliver: const SliverToBoxAdapter(
                    child: SectionTitle(title: 'Shop by category'),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CategoryStrip(horizontalPadding: pad),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(pad, 30, pad, 14),
                  sliver: const SliverToBoxAdapter(child: ProductsHeader()),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: pad),
                  sliver: const ProductGrid(),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
