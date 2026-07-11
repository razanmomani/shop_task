import '../entities/landing_tab.dart';
import '../repositories/navigation_repository.dart';

class SelectTabUseCase {
  SelectTabUseCase(this._repository);

  final NavigationRepository _repository;

  LandingTab call(LandingTab tab) => _repository.selectTab(tab);
}
