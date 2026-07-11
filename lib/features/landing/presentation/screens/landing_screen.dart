import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../favorites/presentation/screens/favorites_screen.dart';
import '../../../products/presentation/screens/home_screen.dart';
import '../cubit/landing_cubit.dart';
import '../cubit/landing_state.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LandingCubit, LandingState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.currentTab.index,
            children: const [
              HomeScreen(),
              FavoritesScreen(),
              CartScreen(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: state.currentTab.index,
            onDestinationSelected: context.read<LandingCubit>().changeTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'Favorite',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_bag_outlined),
                selectedIcon: Icon(Icons.shopping_bag),
                label: 'Cart',
              ),
            ],
          ),
        );
      },
    );
  }
}
