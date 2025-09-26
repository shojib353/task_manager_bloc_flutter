import 'package:dio/dio.dart';
import 'package:task_manager/features/home/data/models/user_model.dart';
abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {

   final Dio dio;
   UserRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<UserModel>> getUsers() async{
    // Simulate fetching data from a remote source
    final response = await dio.get('http://jsonplaceholder.typicode.com/users');
    return (response.data as List).map((user) => UserModel.fromJson(user)).toList();
  }
}