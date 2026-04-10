import 'package:laundry_driver/src/features/auth/domain/repository/user_repository.dart';
import 'package:laundry_driver/src/core/models/models.dart';
import 'package:laundry_driver/src/features/entities.dart';

class UserUsecase {
  final UserRepository repository;
  const UserUsecase({required this.repository});

  Future<ApiResponse<UserEntity>> getUser() => repository.getUser();
}
