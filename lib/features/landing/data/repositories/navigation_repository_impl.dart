import '../../domain/entities/landing_tab.dart';
import '../../domain/repositories/navigation_repository.dart';

class NavigationRepositoryImpl implements NavigationRepository {
  LandingTab _currentTab = LandingTab.home;

  @override
  LandingTab get currentTab => _currentTab;

  @override
  LandingTab selectTab(LandingTab tab) {
    _currentTab = tab;
    return _currentTab;
  }

  @override
  LandingTab goToCart() => selectTab(LandingTab.cart);
}
