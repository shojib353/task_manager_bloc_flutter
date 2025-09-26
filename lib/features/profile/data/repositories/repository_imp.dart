import 'package:task_manager/features/home/data/datasources/user_remote_datasource.dart';
import 'package:task_manager/features/home/domain/entities/user.dart';

import '../../domain/repositories/repository.dart';

class RepositoryIml extends Repository{
  final UserRemoteDataSource remoteDataSource;
  RepositoryIml({required this.remoteDataSource});

  @override
  Future<void> addUser(User user) {
    // TODO: implement addUser
    throw UnimplementedError();
  }

  @override
  Future<void> deleteUser(String id) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<User>> getUsers() {
    return remoteDataSource.getUsers();
  }

  @override
  Future<void> updateUser(User user ) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }

  }