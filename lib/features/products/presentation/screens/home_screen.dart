import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/custom_empty_widget.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/presentation/cubit/cart_state.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';
import '../../../favorites/presentation/cubit/favorites_state.dart';
import '../../../landing/presentation/cubit/landing_cubit.dart';
import '../cubit/products_cubit.dart';
import '../cubit/products_state.dart';
import '../widgets/badge_icon.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Shop',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
              ),
            ),
            titleSpacing: 16,
            actions: [
              IconButton(
                onPressed: context.read<ProductsCubit>().toggleSearch,
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.search, size: 20),
                ),
              ),
              BlocBuilder<CartCubit, CartState>(
                builder: (context, cartState) {
                  return IconButton(
                    onPressed: context.read<LandingCubit>().goToCart,
                    icon: BadgeIcon(
                      icon: Icons.shopping_bag_outlined,
                      count: cartState.totalItems,
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: Column(
            children: [
              if (state.showSearch)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: TextField(
                    key: const ValueKey('home_search_field'),
                    onChanged: context.read<ProductsCubit>().search,
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: AppColors.card,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              Expanded(child: _buildBody(context, state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, ProductsState state) {
    if (state.isLoading && state.products.isEmpty) {
      return const CustomLoadingWidget();
    }

    if (state.error != null && state.products.isEmpty) {
      return CustomErrorWidget(
        message: state.error!,
        onRetry: () => context.read<ProductsCubit>().loadProducts(),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<ProductsCubit>().loadProducts(),
      child: state.filtered.isEmpty
          ? ListView(
              children: const [
                SizedBox(height: 120),
                CustomEmptyWidget(
                  message: 'No products found',
                  icon: Icons.search_off,
                ),
              ],
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.55,
                crossAxisSpacing: 12,
                mainAxisSpacing: 0,
              ),
              itemCount: state.filtered.length,
              itemBuilder: (context, index) {
                final product = state.filtered[index];
                return BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, favoritesState) {
                    return ProductCard(
                      product: product,
                      isFavorite: favoritesState.ids.contains(product.id),
                      onFavoriteToggle: () => context
                          .read<FavoritesCubit>()
                          .toggle(product.id),
                    );
                  },
                );
              },
            ),
    );
  }
}
