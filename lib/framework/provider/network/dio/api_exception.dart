class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;
}

class BadRequestException extends ApiException {
  BadRequestException() : super("Bad Request");
}

class UnauthorizedException extends ApiException {
  UnauthorizedException() : super("Unauthorized");
}

class ServerException extends ApiException {
  ServerException() : super("Server Error");
}

class NetworkException extends ApiException {
  NetworkException() : super("No Internet Connection");
}
