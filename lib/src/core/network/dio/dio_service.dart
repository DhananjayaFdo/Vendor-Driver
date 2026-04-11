// ignore_for_file: unused_element

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/core/network/network.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/entities.dart';

class DioService {
  DioService._internal();

  static final DioService _instance = DioService._internal();
  static DioService get instance => _instance;

  final Map<BaseOptionType, Dio> _dioInstances = {};

  bool _isRefreshing = false;
  Completer<void>? _refreshCompleter;

  int retryCountr = 0;

  Dio _getDioInstance(BaseOptionType type) {
    if (_dioInstances.containsKey(type)) {
      return _dioInstances[type]!;
    } else {
      final option = _getBaseOptions(type);
      final dio = Dio(option);

      dio.interceptors.add(
        InterceptorsWrapper(
          //? onRequest ----
          onRequest: (options, handler) async {
            log('DIO - onRequest');
            try {
              final token = await getToken(type);
              options.headers['Authorization'] = token;
              log("[${options.method}] ${option.baseUrl}${options.path}\n$token");

              return handler.next(options);
            } catch (e) {
              log('Error setting token: $e');
              return handler.reject(DioException(requestOptions: options, error: 'Failed to get valid authorization token'));
            }
          },

          //? onResponse ----
          onResponse: (response, handler) async {
            log('DIO - onResponse: ${response.data}');
            try {
              if (response.statusCode == 200) {
                // Safely decode response data
                dynamic responseData;
                try {
                  if (response.data is String) {
                    responseData = json.decode(response.data);
                  } else {
                    responseData = response.data;
                  }
                } catch (e) {
                  log('Error decoding response: $e');
                  return handler.next(response);
                }

                // Check for unauthorized message in various possible formats
                if (responseData is Map && responseData["Result"] == 'Unauthorized Login Attempt / Token Expired') {
                  log('token-expiry-catch - dio- response');
                  await _refreshToken();
                  return handler.next(await _retry(response.requestOptions, type));
                }
              }
              return handler.next(response);
            } catch (e) {
              log('Error in response interceptor: $e');
              return handler.next(response);
            }
          },

          //? onError ----
          onError: (error, handler) async {
            log('onError: ${error.response?.data}');

            Future<void> retry() async {
              try {
                handler.resolve(await _retry(error.requestOptions, type));
                return;
              } on DioException catch (e) {
                handler.next(e);
              }
            }

            final statusCode = error.response?.statusCode;

            // Try to safely extract result message from error response
            String? resultMessage;
            try {
              if (error.response?.data != null) {
                dynamic errorData = error.response?.data;
                if (errorData is String) {
                  // Try to parse as JSON if it's a string
                  try {
                    Map<String, dynamic> parsed = json.decode(errorData);
                    resultMessage = parsed["Result"]?.toString();
                  } catch (e) {
                    // Not valid JSON, ignore
                  }
                } else if (errorData is Map) {
                  resultMessage = errorData["Result"]?.toString();
                }
              }
            } catch (e) {
              log('Error parsing error response: $e');
            }

            //retry on connection error
            if (error.type == DioExceptionType.connectionError || (error.type == DioExceptionType.unknown && error.error is SocketException)) {
              log('Detected connection error, retrying...');

              try {
                if (retryCountr < 2) {
                  retryCountr++;
                  handler.resolve(await _retry(error.requestOptions, type));
                } else {
                  handler.next(error);
                }
              } catch (e) {
                log('Retry after connection error failed: $e');
                handler.next(error);
              }
            }

            // Handle token expiration in various formats
            bool isTokenExpired = resultMessage == 'Unauthorized Login Attempt / Token Expired' || statusCode == 401 || (error.response?.data is String && error.response!.data.toString().contains('token expired'));

            if (isTokenExpired) {
              log('token-expiry-catch - attempting refresh');
              try {
                await _refreshToken();
                await retry();
              } catch (e) {
                log('Token refresh failed: $e');
                handler.next(error);
              }
            } else {
              return handler.next(error);
            }
          },
        ),
      );

      _dioInstances[type] = dio;
      return dio;
    }
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions, BaseOptionType baseOptionType) async {
    final options = Options(method: requestOptions.method);

    return _getDioInstance(baseOptionType).request<dynamic>(requestOptions.path, data: requestOptions.data, queryParameters: requestOptions.queryParameters, options: options);
  }

  Future<void> _refreshToken() async {
    if (!_isRefreshing) {
      _isRefreshing = true;
      _refreshCompleter = Completer<void>();

      try {
        await _refreshAccessToken();
        _refreshCompleter?.complete();
      } catch (e) {
        log('Error refreshing token: $e');
        _refreshCompleter?.completeError(e);
        rethrow;
      } finally {
        _isRefreshing = false;
        _refreshCompleter = null;
      }
    } else if (_refreshCompleter != null) {
      try {
        await _refreshCompleter!.future;
      } catch (e) {
        log('Waiting for token refresh failed: $e');
        rethrow; // Re-throw to notify caller
      }
    }
  }

  static String _decodeBase64(String str) {
    String output = str.replaceAll('-', '+').replaceAll('_', '/');
    switch (output.length % 4) {
      case 0:
        break;
      case 2:
        output += '==';
        break;
      case 3:
        output += '=';
        break;
      default:
        throw Exception('Illegal base64url string!"');
    }
    return utf8.decode(base64Url.decode(output));
  }

  static Map<String, dynamic> parseJwt(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      throw Exception('invalid token');
    }

    final payload = _decodeBase64(parts[1]);
    final payloadMap = json.decode(payload);
    if (payloadMap is! Map<String, dynamic>) {
      throw Exception('invalid payload');
    }

    return payloadMap;
  }

  static String? _decodeJwt(String? token) {
    if (token == null || token.isEmpty) {
      log('Cannot decode null or empty token');
      return null;
    }

    try {
      Map<String, dynamic> tokenDecoded = parseJwt(token);
      String? userID = tokenDecoded['userid']?.toString();
      return userID;
    } catch (e) {
      log('Error decoding JWT: $e');
      return null;
    }
  }

  Future<String> _refreshAccessToken() async {
    log("-----------------> running refreshToken");

    try {
      final refreshToken = await SecureStorageService().readData(Queries.refreshToken);

      if ((refreshToken ?? "").isEmpty) {
        throw Exception('Refresh token is missing or empty');
      }

      Map<String, dynamic> data = {"refresh_token": refreshToken};

      final baseOptions = _getBaseOptions(BaseOptionType.auth);
      final tempDio = Dio(baseOptions);

      Response res = await tempDio.post(Apis.refresh, data: data);

      final response = ApiResponse<LoginEntity>.fromJson(response: res.data, toData: (data) => LoginEntity.fromJson(data));

      if (response.success) {
        final accessToken = response.data?.accessToken ?? "";
        final refreshToken = response.data?.refreshToken ?? "";
        final user = response.data?.user;

        if (accessToken.isEmpty || refreshToken.isEmpty) {
          throw Exception(ResponseMsgs.accessOrRefreshTokenNotFound);
        } else if (user == null || (user.id ?? "").isEmpty) {
          throw Exception(ResponseMsgs.userDataFetchFailed);
        } else {
          SecureStorageService().writeData(Queries.accessToken, accessToken);
          SecureStorageService().writeData(Queries.refreshToken, refreshToken);

          return accessToken;
        }
      } else {
        throw Exception(response.error?.message);
      }
    } on DioException catch (e, s) {
      debugPrint("REFRESH TOKEN API DIO ERROR\n$e\n$s");
      if (e.response != null) {
        final error = ApiResponse<LoginEntity>.fromError(response: e.response?.data);
        throw error;
      } else {
        final error = ApiResponse<LoginEntity>.fromError(message: e.message);
        throw error;
      }
    } catch (e, s) {
      debugPrint("REFRESH TOKEN API ERROR\n$e\n$s");
      final error = ApiResponse<LoginEntity>.fromError(message: e.toString());
      throw error;
    }
  }

  /// Get Request for RewardStickApp
  Future<Response<T>> get<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken, void Function(int, int)? onReceiveProgress, BaseOptionType baseOptionType = BaseOptionType.org}) async {
    try {
      final dio = _getDioInstance(baseOptionType);

      final res = await dio.get<T>(path, data: data, queryParameters: queryParameters, options: options, onReceiveProgress: onReceiveProgress);

      log('url: ${dio.options.baseUrl}$path');
      log('queryParameters: ${jsonEncode(queryParameters)}');
      log('response: ${jsonEncode(res.data)}');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  /// Post Request for RewardStickApp
  Future<Response<T>> post<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken, void Function(int, int)? onSendProgress, void Function(int, int)? onReceiveProgress, BaseOptionType baseOptionType = BaseOptionType.org}) async {
    try {
      final dio = _getDioInstance(baseOptionType);

      log('request: ${jsonEncode(data)}');

      final res = await dio.post<T>(path, data: data, queryParameters: queryParameters, options: options, cancelToken: cancelToken, onSendProgress: onSendProgress, onReceiveProgress: onReceiveProgress);
      log('url: ${dio.options.baseUrl}$path');
      log('query: $queryParameters');
      log('request: $data');
      log('response: ${res.data}');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response<T>> put<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken, void Function(int, int)? onSendProgress, void Function(int, int)? onReceiveProgress, BaseOptionType baseOptionType = BaseOptionType.org}) async {
    try {
      final dio = _getDioInstance(baseOptionType);

      final res = await dio.put<T>(path, data: data, queryParameters: queryParameters, options: options, cancelToken: cancelToken, onSendProgress: onSendProgress, onReceiveProgress: onReceiveProgress);
      log('url: ${dio.options.baseUrl}$path');
      log('request: $data');
      log('response: ${res.data}');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  /// Delete Request for RewardStickApp
  Future<Response<T>> delete<T>(String path, {Map<String, dynamic>? queryParameters, CancelToken? cancelToken, ProgressCallback? onReceiveProgress, BaseOptionType baseOptionType = BaseOptionType.org}) async {
    try {
      final dio = _getDioInstance(baseOptionType);
      final res = await dio.delete<T>(path, cancelToken: cancelToken, queryParameters: queryParameters);

      log('url: ${dio.options.baseUrl}$path');
      log('response: ${res.data}');

      return res;
    } catch (e) {
      rethrow;
    }
  }

  BaseOptions _getBaseOptions(BaseOptionType type) {
    return BaseOptions(baseUrl: Constants.config.baseUrl, contentType: Headers.jsonContentType, responseType: ResponseType.json);
  }

  /// Calls Create token method and send the necessary data for each base option type
  static Future<String> getToken(BaseOptionType optionType) async {
    final token = await SecureStorageService().readData(Queries.accessToken);
    return 'Bearer $token';
  }
}

enum BaseOptionType { auth, org, prod, inventory, procurement }
