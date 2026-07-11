import '../repositories/cart_repository.dart';

class UpdateCartQuantityUseCase {
  UpdateCartQuantityUseCase(this._repository);

  final CartRepository _repository;

  Future<void> call(int id, int quantity) =>
      _repository.updateQuantity(id, quantity);
}
