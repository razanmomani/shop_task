enum LandingTab {
  home,
  favorites,
  cart;

  static LandingTab fromIndex(int index) => LandingTab.values[index];
}
