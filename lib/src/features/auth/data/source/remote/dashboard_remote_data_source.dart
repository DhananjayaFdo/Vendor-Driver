// import 'package:dio/dio.dart';
// import 'package:laundry_driver/src/core/models/models.dart';
// import 'package:laundry_driver/src/core/network/network.dart';
// import 'package:laundry_driver/src/features/entities.dart';

// class DashboardRemoteDataSource {
//   final DioService _dio;

//   DashboardRemoteDataSource({DioService? dio}) : _dio = dio ?? DioService.instance;

//   Future<ApiResponse<DashboardStatsEntity>> getDashboardStats() async {
//     Response response = await _dio.get(Apis.dashboardStats);

//     return ApiResponse<DashboardStatsEntity>.fromJson(response: response.data, toData: (data) => DashboardStatsEntity.fromJson(data));
//   }
// }
