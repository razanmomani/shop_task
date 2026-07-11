import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_empty_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../products/presentation/cubit/products_state.dart';
import '../../../products/presentation/widgets/product_card.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/favorites_state.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, favoritesState) {
          if (favoritesState.ids.isEmpty) {
            return const CustomEmptyWidget(
              message: 'No favorites yet',
              icon: Icons.favorite_border,
            );
          }

          return BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              final products = state.products
                  .where((p) => favoritesState.ids.contains(p.id))
                  .toList();

              if (products.isEmpty && state.isLoading) {
                return const CustomLoadingWidget();
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.54,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    product: product,
                    isFavorite: true,
                    onFavoriteToggle: () => context
                        .read<FavoritesCubit>()
                        .toggle(product.id),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
