import 'package:dio/dio.dart';
import 'endpoints.dart';

class ApiClient {
  ApiClient() : _dio = Dio(BaseOptions(baseUrl: Endpoints.baseUrl));

  final Dio _dio;

  Future<Response<dynamic>> get(String path) => _dio.get(path);
}
