import 'package:laundry_driver/src/core/constants/constants.dart';

class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final DateTime? timestamp;
  final ApiError? error;

  ApiResponse({required this.success, this.data, this.message, this.timestamp, this.error});

  factory ApiResponse.fromJson({required Map<String, dynamic> response, required T Function(dynamic) toData, String dataKey = Queries.data}) {
    final success = response[Queries.success] ?? false;
    final data = response[dataKey];
    final message = response[Queries.message] ?? "";
    final timestamp = response[Queries.timestamp];

    return ApiResponse(success: success, data: toData(data), message: message, timestamp: DateTime.tryParse(timestamp ?? ""));
  }

  factory ApiResponse.fromError({Map<String, dynamic>? response, String? message}) {
    final success = false;
    final error = message ?? response?[Queries.error];
    final timestamp = response?[Queries.timestamp];
    return ApiResponse(
      success: success,
      error: error is String ? ApiError(message: error) : ApiError.fromJson(error ?? {}),
      timestamp: DateTime.tryParse(timestamp ?? ""),
    );
  }
}

class ApiError {
  String? code;
  String? message;

  ApiError({this.code, this.message});

  factory ApiError.fromJson(Map<String, dynamic> json) => ApiError(code: json[Queries.code], message: json[Queries.message]);
}
