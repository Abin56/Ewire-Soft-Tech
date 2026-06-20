class AppException implements Exception {
  const AppException(
    this.message, {
    this.statusCode,
    this.isConnectionError = false,
  });

  final String message;
  final int? statusCode;

  final bool isConnectionError;

  factory AppException.fromStatusCode(int? status) =>
      AppException(_messageForStatus(status), statusCode: status);

  static String _messageForStatus(int? status) {
    switch (status) {
      case 400:
        return 'Bad request.';
      case 401:
        return 'Unauthorized.';
      case 403:
        return 'Access denied.';
      case 404:
        return 'The requested item was not found.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return 'Unexpected error (${status ?? 'unknown'}).';
    }
  }

  @override
  String toString() => 'AppException(${statusCode ?? '-'}): $message';
}
