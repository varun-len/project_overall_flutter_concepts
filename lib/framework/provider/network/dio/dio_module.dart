import 'package:all_concepts_practice/framework/provider/network/api_endpoint.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'dio_interceptor.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio dio(
    AuthInterceptor authInterceptor,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.addAll([authInterceptor]);

    return dio;
  }
}
