import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_usecase.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._getProducts) : super(const ProductsState());

  final GetProductsUseCase _getProducts;

  Future<void> loadProducts() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final products = await _getProducts();
      emit(
        state.copyWith(
          products: products,
          filtered: _filter(products, state.searchQuery),
          isLoading: false,
          clearError: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to load products. Pull to refresh.',
        ),
      );
    }
  }

  void search(String query) {
    emit(
      state.copyWith(
        searchQuery: query,
        filtered: _filter(state.products, query),
      ),
    );
  }

  void toggleSearch() {
    emit(state.copyWith(showSearch: !state.showSearch));
  }

  List<Product> _filter(List<Product> products, String query) {
    if (query.trim().isEmpty) return products;
    final lower = query.toLowerCase();
    return products
        .where((p) => p.title.toLowerCase().contains(lower))
        .toList();
  }
}
