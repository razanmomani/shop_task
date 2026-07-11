import '../../domain/entities/landing_tab.dart';

class LandingState {
  const LandingState({this.currentTab = LandingTab.home});

  final LandingTab currentTab;

  LandingState copyWith({LandingTab? currentTab}) {
    return LandingState(currentTab: currentTab ?? this.currentTab);
  }
}
