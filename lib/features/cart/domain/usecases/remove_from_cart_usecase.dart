import '../repositories/cart_repository.dart';

class RemoveFromCartUseCase {
  RemoveFromCartUseCase(this._repository);

  final CartRepository _repository;

  Future<void> call(int id) => _repository.removeItem(id);
}
