import '../../../products/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._local);

  final CartLocalDataSource _local;

  @override
  Future<List<CartItem>> getItems() => _local.getItems();

  @override
  Future<void> addProduct(Product product) => _local.addProduct(product);

  @override
  Future<void> updateQuantity(int id, int quantity) =>
      _local.updateQuantity(id, quantity);

  @override
  Future<void> removeItem(int id) => _local.removeItem(id);
}
