import '../../../products/domain/entities/product.dart';
import '../repositories/cart_repository.dart';

class AddToCartUseCase {
  AddToCartUseCase(this._repository);

  final CartRepository _repository;

  Future<void> call(Product product) => _repository.addProduct(product);
}
