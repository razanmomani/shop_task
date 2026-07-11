import 'package:shared_preferences/shared_preferences.dart';

import '../../features/cart/data/datasources/cart_local_datasource.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/cart/domain/usecases/add_to_cart_usecase.dart';
import '../../features/cart/domain/usecases/get_cart_usecase.dart';
import '../../features/cart/domain/usecases/remove_from_cart_usecase.dart';
import '../../features/cart/domain/usecases/update_cart_quantity_usecase.dart';
import '../../features/cart/presentation/cubit/cart_cubit.dart';
import '../../features/favorites/data/datasources/favorites_local_datasource.dart';
import '../../features/favorites/data/repositories/favorites_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorites_repository.dart';
import '../../features/favorites/domain/usecases/load_favorites_usecase.dart';
import '../../features/favorites/domain/usecases/toggle_favorite_usecase.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../features/landing/data/repositories/navigation_repository_impl.dart';
import '../../features/landing/domain/repositories/navigation_repository.dart';
import '../../features/landing/domain/usecases/go_to_cart_tab_usecase.dart';
import '../../features/landing/domain/usecases/select_tab_usecase.dart';
import '../../features/landing/presentation/cubit/landing_cubit.dart';
import '../../features/products/data/datasources/products_remote_datasource.dart';
import '../../features/products/data/repositories/products_repository_impl.dart';
import '../../features/products/domain/repositories/products_repository.dart';
import '../../features/products/domain/usecases/get_products_usecase.dart';
import '../../features/products/presentation/cubit/products_cubit.dart';
import '../network/api_client.dart';
import '../storage/prefs_storage.dart';
import '../storage/sqlite_storage.dart';
import 'get_it_instance.dart';

Future<void> setupInjection() async {
  final prefs = await SharedPreferences.getInstance();

  getIt.registerSingleton<PrefsStorage>(PrefsStorage(prefs));
  getIt.registerLazySingleton(SqliteStorage.new);
  getIt.registerLazySingleton(ApiClient.new);

  getIt.registerLazySingleton(
    () => ProductsRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton(() => GetProductsUseCase(getIt()));
  getIt.registerFactory(
    () => ProductsCubit(getIt())..loadProducts(),
  );

  getIt.registerLazySingleton(
    () => FavoritesLocalDataSource(getIt<PrefsStorage>()),
  );
  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton(() => LoadFavoritesUseCase(getIt()));
  getIt.registerLazySingleton(() => ToggleFavoriteUseCase(getIt()));
  getIt.registerFactory(
    () => FavoritesCubit(getIt(), getIt())..load(),
  );

  getIt.registerLazySingleton(
    () => CartLocalDataSource(getIt<SqliteStorage>()),
  );
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton(() => GetCartUseCase(getIt()));
  getIt.registerLazySingleton(() => AddToCartUseCase(getIt()));
  getIt.registerLazySingleton(() => UpdateCartQuantityUseCase(getIt()));
  getIt.registerLazySingleton(() => RemoveFromCartUseCase(getIt()));
  getIt.registerFactory(
    () => CartCubit(getIt(), getIt(), getIt(), getIt())..loadCart(),
  );

  getIt.registerLazySingleton<NavigationRepository>(
    NavigationRepositoryImpl.new,
  );
  getIt.registerLazySingleton(() => SelectTabUseCase(getIt()));
  getIt.registerLazySingleton(() => GoToCartTabUseCase(getIt()));
  getIt.registerFactory(() => LandingCubit(getIt(), getIt()));
}
