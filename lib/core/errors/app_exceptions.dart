class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic data;

  AppException(this.message, [this.code, this.data]);

  @override
  String toString() => 'AppException: $message';
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message, 'NETWORK_ERROR');
}

class ServerException extends AppException {
  ServerException(String message) : super(message, 'SERVER_ERROR');
}

class BadRequestException extends AppException {
  BadRequestException(String message) : super(message, 'BAD_REQUEST');
}

class UnauthorizedException extends AppException {
  UnauthorizedException(String message) : super(message, 'UNAUTHORIZED');
}

class ForbiddenException extends AppException {
  ForbiddenException(String message) : super(message, 'FORBIDDEN');
}

class NotFoundException extends AppException {
  NotFoundException(String message) : super(message, 'NOT_FOUND');
}

class ValidationException extends AppException {
  ValidationException(String message, [dynamic errors])
      : super(message, 'VALIDATION_ERROR', errors);

  Map<String, dynamic>? get errors => data as Map<String, dynamic>?;
}

class CacheException extends AppException {
  CacheException(String message) : super(message, 'CACHE_ERROR');
}

class LocationException extends AppException {
  LocationException(String message) : super(message, 'LOCATION_ERROR');
}

class PermissionException extends AppException {
  PermissionException(String message) : super(message, 'PERMISSION_ERROR');
}

class BiometricException extends AppException {
  BiometricException(String message) : super(message, 'BIOMETRIC_ERROR');
}

class RatingProviderException extends AppException {
  RatingProviderException(String message) : super(message, 'RATING_PROVIDER_ERROR');
}

class PaymentException extends AppException {
  PaymentException(String message) : super(message, 'PAYMENT_ERROR');
}

class CourtBookingException extends AppException {
  CourtBookingException(String message) : super(message, 'COURT_BOOKING_ERROR');
}