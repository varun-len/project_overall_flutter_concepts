import 'package:all_concepts_practice/framework/provider/network/api_response.dart';
import 'package:all_concepts_practice/framework/provider/network/dio/api_exception.dart';
import 'package:dio/dio.dart';

ApiResponse<dynamic> handleError(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.connectionError) {
    return ApiResponse(error: NetworkException().message);
  }

  switch (e.response?.statusCode) {
    case 400:
      return ApiResponse(error: BadRequestException().message);
    case 401:
    case 403:
      return ApiResponse(error: UnauthorizedException().message);
    case 500:
      return ApiResponse(error: ServerException().message);
    default:
      return ApiResponse(error: e.message ?? "Unknown error");
  }
}