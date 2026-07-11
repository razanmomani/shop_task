import '../../domain/entities/product.dart';

class ProductsState {
  const ProductsState({
    this.products = const [],
    this.filtered = const [],
    this.isLoading = false,
    this.error,
    this.searchQuery = '',
    this.showSearch = false,
  });

  final List<Product> products;
  final List<Product> filtered;
  final bool isLoading;
  final String? error;
  final String searchQuery;
  final bool showSearch;

  ProductsState copyWith({
    List<Product>? products,
    List<Product>? filtered,
    bool? isLoading,
    String? error,
    String? searchQuery,
    bool? showSearch,
    bool clearError = false,
  }) {
    return ProductsState(
      products: products ?? this.products,
      filtered: filtered ?? this.filtered,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      searchQuery: searchQuery ?? this.searchQuery,
      showSearch: showSearch ?? this.showSearch,
    );
  }
}
