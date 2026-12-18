class ApiResponse<T> {
  final int statusCode;
  final bool success;
  final String message;
  final T? data;

  const ApiResponse({
    required this.statusCode,
    required this.success,
    required this.message,
    this.data,
  });

  bool get isSuccess => success;
}