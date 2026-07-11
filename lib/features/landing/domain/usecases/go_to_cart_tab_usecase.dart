import '../entities/landing_tab.dart';
import '../repositories/navigation_repository.dart';

class GoToCartTabUseCase {
  GoToCartTabUseCase(this._repository);

  final NavigationRepository _repository;

  LandingTab call() => _repository.goToCart();
}
