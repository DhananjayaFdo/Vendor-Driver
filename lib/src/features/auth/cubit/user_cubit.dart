import 'package:bloc/bloc.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/auth/domain/usecase/user_usecase.dart';
import 'package:laundry_driver/src/features/entities.dart';

class UserCubit extends Cubit<UserEntity?> {
  final UserUsecase usecase;
  final ConnectivityCubit connectivity;
  UserCubit({required this.usecase, required this.connectivity}) : super(null);

  Future<bool> getUser() async {
    final result = await usecase.getUser();
    if (result.success) {
      emit(result.data);
      return true;
    } else {
      emit(null);
      return false;
    }
  }

  void setUser(UserEntity user) {
    emit(user);
  }
}
