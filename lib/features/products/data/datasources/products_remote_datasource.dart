import '../../../../core/network/api_client.dart';
import '../../../../core/network/endpoints.dart';
import '../models/product_model.dart';

class ProductsRemoteDataSource {
  ProductsRemoteDataSource(this._api);

  final ApiClient _api;

  Future<List<ProductModel>> getProducts() async {
    final response = await _api.get(Endpoints.products);
    final data = response.data as List<dynamic>;
    return data
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
