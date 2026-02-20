/// Generic wrapper for the standard backend response format:
/// ```json
/// { "success": true, "data": <T>, "message": "..." }
/// ```
class ApiResponse<T> {
  const ApiResponse({
    required this.success,
    this.data,
    this.message,
  });

  /// Creates an [ApiResponse] from a decoded JSON [Map].
  ///
  /// [fromJsonT] converts the raw `data` field into [T].
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] as bool? ?? false,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
      message: json['message'] as String?,
    );
  }

  final bool success;
  final T? data;
  final String? message;
}
