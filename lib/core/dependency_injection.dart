import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:task_manager/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:task_manager/features/auth/domain/repositories/auth_repository.dart';
import 'package:task_manager/features/auth/presentation/Auth_bloc/auth_bloc.dart';
import 'package:task_manager/features/home/data/datasources/user_remote_datasource.dart';
import 'package:task_manager/features/home/domain/repositories/repository.dart';
import 'package:task_manager/features/home/presentation/home_bloc/home_bloc.dart';

import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/login_user.dart';
import '../features/auth/domain/usecases/signup_user.dart';
import '../features/home/data/repositories/repository_imp.dart';
import '../features/home/domain/usecases/get_users.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependency() async{
  // Register your dependencies here
  final Dio dio = Dio();
  getIt.registerLazySingleton<Dio>(() => dio);
  // Add other dependencies as needed
  getIt.registerLazySingleton<UserRemoteDataSource>( () => UserRemoteDataSourceImpl(dio: getIt()));
  getIt.registerLazySingleton<Repository>( () => RepositoryIml(remoteDataSource: getIt()));
  getIt.registerLazySingleton(() => GetUsers(getIt()));
  getIt.registerLazySingleton(() => HomeBloc(getIt()));

  // Firebase
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // DataSource
  getIt.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(firebaseAuth: getIt()),
  );

  // Repository
  getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  // UseCases
  getIt.registerLazySingleton<LoginUser>(() => LoginUser(getIt()));
  getIt.registerLazySingleton<SignupUser>(() => SignupUser(getIt()));

  // Bloc
  getIt.registerLazySingleton(() => AuthBloc(loginUser: getIt(), signupUser: getIt()));
}