import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/landing_tab.dart';
import '../../domain/usecases/go_to_cart_tab_usecase.dart';
import '../../domain/usecases/select_tab_usecase.dart';
import 'landing_state.dart';

class LandingCubit extends Cubit<LandingState> {
  LandingCubit(this._selectTab, this._goToCart)
      : super(const LandingState());

  final SelectTabUseCase _selectTab;
  final GoToCartTabUseCase _goToCart;

  void changeTab(int index) {
    final tab = _selectTab(LandingTab.fromIndex(index));
    emit(state.copyWith(currentTab: tab));
  }

  void goToCart() {
    final tab = _goToCart();
    emit(state.copyWith(currentTab: tab));
  }
}
