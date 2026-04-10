import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:laundry_driver/src/core/models/models.dart';

Future<ApiResponse<T>> networkTryCatchHandler<T>({required Future<ApiResponse<T>> Function() request, required String printMsg}) async {
  try {
    final response = await request();
    return response;
  } on DioException catch (e, s) {
    debugPrint("DIO $printMsg API ERROR\n$e\n$s");

    if (e.response != null) {
      final data = e.response?.data;
      return ApiResponse<T>.fromError(response: data);
    } else {
      return ApiResponse<T>.fromError(message: e.message ?? "Network error occurred");
    }
  } catch (e, s) {
    debugPrint("$printMsg API ERROR\n$e\n$s");

    return ApiResponse<T>.fromError(message: e.toString());
  }
}
