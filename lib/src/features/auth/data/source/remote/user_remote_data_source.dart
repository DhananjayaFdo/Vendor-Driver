import 'package:dio/dio.dart';
import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/core/network/network.dart';
import 'package:laundry_driver/src/features/entities.dart';

class UserRemoteDataSource {
  final DioService _dio;

  UserRemoteDataSource({DioService? dio}) : _dio = dio ?? DioService.instance;

  Future<ApiResponse<UserEntity>> getUser() async {
    Response response = await _dio.get(Apis.userGet, baseOptionType: BaseOptionType.auth);

    return ApiResponse<UserEntity>.fromJson(response: response.data, toData: (data) => UserEntity.fromJson(data));
  }
}
