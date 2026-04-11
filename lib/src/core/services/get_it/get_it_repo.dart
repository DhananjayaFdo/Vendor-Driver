import 'package:get_it/get_it.dart';
import 'package:laundry_driver/src/core/network/network.dart';
import 'package:laundry_driver/src/core/services/services.dart';
import 'package:laundry_driver/src/features/auth/bloc/auth_bloc.dart';
import 'package:laundry_driver/src/features/auth/cubit/user_cubit.dart';
import 'package:laundry_driver/src/features/auth/data/repository/auth_data_source_impl.dart';
import 'package:laundry_driver/src/features/auth/data/repository/user_data_source_impl.dart';
import 'package:laundry_driver/src/features/auth/data/source/remote/auth_remote_data_source.dart';
import 'package:laundry_driver/src/features/auth/data/source/remote/user_remote_data_source.dart';
import 'package:laundry_driver/src/features/auth/domain/repository/auth_repository.dart';
import 'package:laundry_driver/src/features/auth/domain/repository/user_repository.dart';
import 'package:laundry_driver/src/features/auth/domain/usecase/auth_usecase.dart';
import 'package:laundry_driver/src/features/auth/domain/usecase/user_usecase.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerSingleton<SecureStorageService>(SecureStorageService());
  getIt.registerSingleton<DioService>(DioService.instance);
  getIt.registerSingleton<ConnectivityCubit>(ConnectivityCubit());

  getIt.registerLazySingleton<UserRemoteDataSource>(() => UserRemoteDataSource(dio: getIt<DioService>()));
  getIt.registerLazySingleton<UserRepository>(() => UserDataSourceImpl(source: getIt<UserRemoteDataSource>()));
  getIt.registerLazySingleton<UserUsecase>(() => UserUsecase(repository: getIt<UserRepository>()));
  getIt.registerLazySingleton<UserCubit>(() => UserCubit(usecase: getIt(), connectivity: getIt()));

  getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource(dio: getIt<DioService>()));
  getIt.registerLazySingleton<AuthRepository>(() => AuthDataSourceImpl(source: getIt<AuthRemoteDataSource>()));
  getIt.registerLazySingleton<AuthUsecase>(() => AuthUsecase(authRepository: getIt<AuthRepository>()));
  getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(usecase: getIt(), storage: getIt(), connectivity: getIt()));
}
