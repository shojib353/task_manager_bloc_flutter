import 'package:task_manager/features/home/domain/entities/user.dart';

import '../repositories/repository.dart';

class GetUsers {
  // Implementation of the use case to get users

  final Repository userRepository;
  GetUsers(this.userRepository);
  Future<List<User>> call() => userRepository.getUsers();
}
