import 'package:laundry_driver/src/core/models/response_model.dart';
import 'package:laundry_driver/src/core/network/try_catch_handler.dart';
import 'package:laundry_driver/src/features/auth/data/source/remote/user_remote_data_source.dart';
import 'package:laundry_driver/src/features/auth/domain/repository/user_repository.dart';
import 'package:laundry_driver/src/features/entities.dart';

class UserDataSourceImpl extends UserRepository {
  final UserRemoteDataSource source;
  UserDataSourceImpl({required this.source});

  @override
  Future<ApiResponse<UserEntity>> getUser() async => networkTryCatchHandler(request: () => source.getUser(), printMsg: "USER GET");
}
