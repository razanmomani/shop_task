import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/entities/product.dart';
import '../../domain/usecases/add_to_cart_usecase.dart';
import '../../domain/usecases/get_cart_usecase.dart';
import '../../domain/usecases/remove_from_cart_usecase.dart';
import '../../domain/usecases/update_cart_quantity_usecase.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._getCart,
    this._addToCart,
    this._updateQuantity,
    this._removeFromCart,
  ) : super(const CartState());

  final GetCartUseCase _getCart;
  final AddToCartUseCase _addToCart;
  final UpdateCartQuantityUseCase _updateQuantity;
  final RemoveFromCartUseCase _removeFromCart;

  Future<void> loadCart() async {
    emit(state.copyWith(isLoading: true));
    final items = await _getCart();
    emit(state.copyWith(items: items, isLoading: false));
  }

  Future<void> addProduct(Product product) async {
    await _addToCart(product);
    await loadCart();
  }

  Future<void> increment(int id) async {
    final item = state.items.firstWhere((i) => i.id == id);
    await _updateQuantity(id, item.quantity + 1);
    await loadCart();
  }

  Future<void> decrement(int id) async {
    final item = state.items.firstWhere((i) => i.id == id);
    await _updateQuantity(id, item.quantity - 1);
    await loadCart();
  }

  Future<void> remove(int id) async {
    await _removeFromCart(id);
    await loadCart();
  }
}
