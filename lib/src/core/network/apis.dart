import 'package:laundry_driver/src/core/constants/constants.dart';

class Apis {
  //auth
  static const driverReqOTP = "api/v1/auth/driver/request-otp";
  static const refresh = "api/v1/auth/auth/refresh";
  static const userGet = "api/v1/driver/profile";
  static const dashboardStats = "api/v1/vendor/dashboard";
  static const verifyOtp = "api/v1/auth/driver/verify-otp";

  //services
  static const listServices = "api/v1/vendor/services";
  static const createService = "api/v1/vendor/services";
  static const updateService = EndPointPath("api/v1/vendor/services/{${Queries.id}}");
  static const deleteService = EndPointPath("api/v1/vendor/services/{${Queries.id}}");
}

class EndPointPath {
  const EndPointPath(this._path);

  final String _path;

  @override
  String toString([Map<String, dynamic>? params]) => withPathParameters(params);

  String withPathParameters(Map<String, dynamic>? params) {
    if ((params ?? {}).isEmpty) {
      if (_path.contains('{')) {
        throw 'one or more parameters are missing!';
      }
      return _path;
    }
    String path = _path;
    params!.forEach((key, value) {
      path = path.replaceAll('{$key}', value.toString());
    });
    if (path.contains('{')) {
      throw 'one or more parameters are missing!';
    }
    return path;
  }
}
