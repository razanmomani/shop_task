import '../entities/landing_tab.dart';

abstract class NavigationRepository {
  LandingTab get currentTab;
  LandingTab selectTab(LandingTab tab);
  LandingTab goToCart();
}
