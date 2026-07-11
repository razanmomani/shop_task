import '../../domain/entities/cart_item.dart';

class CartState {
  const CartState({
    this.items = const [],
    this.isLoading = false,
  });

  final List<CartItem> items;
  final bool isLoading;

  int get totalItems =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold<double>(0, (sum, item) => sum + item.subtotal);

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
