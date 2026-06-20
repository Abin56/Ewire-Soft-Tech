import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../cart/presentation/cart_feedback.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../products/data/models/product.dart';
import '../../../products/presentation/providers/products_provider.dart';
import '../../data/home_categories.dart';
import '../../data/home_mock_data.dart';
import '../../data/home_models.dart';
import '../widgets/category_rail.dart';
import '../widgets/greeting_header.dart';
import '../widgets/home_products_sliver.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/promo_carousel.dart';
import '../widgets/section_header.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  final _scrollController = ScrollController();
  String _query = '';
  int _categoryIndex = 0;

  bool get _searching => _query.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _searchFocus.addListener(_scrollToTopWhenSearchFocused);
  }

  @override
  void dispose() {
    _searchFocus.removeListener(_scrollToTopWhenSearchFocused);
    _searchFocus.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _scrollToTopWhenSearchFocused() {
    if (!_searchFocus.hasFocus || !_scrollController.hasClients) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _onSearchChanged(String value) => setState(() => _query = value);

  void _onCategorySelected(int index) =>
      setState(() => _categoryIndex = index);

  void _openCatalog() => context.pushNamed(AppRoutes.products);

  void _openCart() => openCart(context);

  void _openProduct(Product product) => context.pushNamed(
    AppRoutes.productDetail,
    pathParameters: {'id': '${product.id}'},
    extra: product,
  );

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(productsProvider);
    final cartCount = ref.watch(cartProvider).itemCount;
    final categories = buildHomeCategories(products.valueOrNull ?? const []);
    final categoryIndex = _categoryIndex.clamp(0, categories.length - 1);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          controller: _scrollController,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            _headerSliver(cartCount),
            if (!_searching) ..._browsingSlivers(categories, categoryIndex),
            _gapSliver(AppSpacing.lg),
            HomeProductsSliver(
              query: _query,
              category: categories[categoryIndex],
              onOpenProduct: _openProduct,
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerSliver(int cartCount) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.sm,
        AppSpacing.page,
        0,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          children: [
            if (!_searching) ...[
              GreetingHeader(
                name: 'Abin',
                cartCount: cartCount,
                onCartTap: _openCart,
              ),
              SizedBox(height: AppSpacing.lg),
            ],
            HomeSearchBar(
              controller: _searchController,
              focusNode: _searchFocus,
              onChanged: _onSearchChanged,
              onFilterTap: _openCatalog,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _browsingSlivers(
    List<HomeCategory> categories,
    int selectedIndex,
  ) {
    return [
      _gapSliver(AppSpacing.lg),
      SliverToBoxAdapter(
        child: CategoryRail(
          categories: categories,
          selectedIndex: selectedIndex,
          onSelected: _onCategorySelected,
        ),
      ),
      _gapSliver(AppSpacing.section),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
        sliver: SliverToBoxAdapter(
          child: PromoCarousel(promos: homePromos, onTap: _openCatalog),
        ),
      ),
      _gapSliver(AppSpacing.section),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Popular Products',
            actionLabel: 'View all',
            onAction: _openCatalog,
          ),
        ),
      ),
    ];
  }

  Widget _gapSliver(double height) =>
      SliverToBoxAdapter(child: SizedBox(height: height));
}
