import '../../../../core/storage/sqlite_storage.dart';
import '../../../products/domain/entities/product.dart';
import '../models/cart_item_model.dart';

class CartLocalDataSource {
  CartLocalDataSource(this._storage);

  final SqliteStorage _storage;

  Future<List<CartItemModel>> getItems() async {
    final rows = await _storage.query(SqliteStorage.cartTable);
    return rows.map(CartItemModel.fromMap).toList();
  }

  Future<void> addProduct(Product product) async {
    final existing = await _storage.query(
      SqliteStorage.cartTable,
      where: 'id = ?',
      whereArgs: [product.id],
    );

    if (existing.isEmpty) {
      await _storage.insert(SqliteStorage.cartTable, {
        'id': product.id,
        'title': product.title,
        'price': product.price,
        'image': product.image,
        'quantity': 1,
      });
    } else {
      final qty = (existing.first['quantity'] as int) + 1;
      await _storage.update(
        SqliteStorage.cartTable,
        {'quantity': qty},
        where: 'id = ?',
        whereArgs: [product.id],
      );
    }
  }

  Future<void> updateQuantity(int id, int quantity) async {
    if (quantity <= 0) {
      await _storage.delete(
        SqliteStorage.cartTable,
        where: 'id = ?',
        whereArgs: [id],
      );
    } else {
      await _storage.update(
        SqliteStorage.cartTable,
        {'quantity': quantity},
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }

  Future<void> removeItem(int id) async {
    await _storage.delete(
      SqliteStorage.cartTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
