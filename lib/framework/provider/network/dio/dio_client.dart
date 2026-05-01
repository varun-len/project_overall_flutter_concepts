import 'package:all_concepts_practice/framework/provider/network/api_response.dart';
import 'package:all_concepts_practice/framework/provider/network/response_handlers/handle_error.dart';
import 'package:all_concepts_practice/framework/provider/network/response_handlers/handle_resposne.dart';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DioClient {
  final Dio _dio;

  DioClient(this._dio);


  // GET

  Future<ApiResponse<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams);

      return handleResponse(response);
    } on DioException catch (e) {
      return handleError(e);
    }
  }


  // POST

  Future<ApiResponse<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParams,
      );

      return handleResponse(response);
    } on DioException catch (e) {
      return handleError(e);
    }
  }


  // PUT

  Future<ApiResponse<dynamic>> put(String path, {dynamic data}) async {
    try {
      final response = await _dio.put(path, data: data);

      return handleResponse(response);
    } on DioException catch (e) {
      return handleError(e);
    }
  }
  
  // DELETE

  Future<ApiResponse<dynamic>> delete(String path, {dynamic data}) async {
    try {
      final response = await _dio.delete(path, data: data);

      return handleResponse(response);
    } on DioException catch (e) {
      return handleError(e);
    }
  }


  // PATCH

  Future<ApiResponse<dynamic>> patch(String path, {dynamic data}) async {
    try {
      final response = await _dio.patch(path, data: data);

      return handleResponse(response);
    } on DioException catch (e) {
      return handleError(e);
    }
  }


  // COMMON RESPONSE HANDLER


  
}
