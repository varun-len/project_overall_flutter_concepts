import 'package:all_concepts_practice/framework/provider/network/api_response.dart';
import 'package:dio/dio.dart';

ApiResponse<dynamic> handleResponse(Response response) {
  final statusCode = response.statusCode ?? 0;

  if (statusCode >= 200 && statusCode < 300) {
    return ApiResponse(data: response.data);
  } else {
    return ApiResponse(
      error: "Something went wrong (${response.statusCode})",
    );
  }
}