import 'package:task_manager/features/home/domain/entities/user.dart';

abstract class Repository {
  Future<List<User>> getUsers();
  Future<void> addUser(User user);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);

}