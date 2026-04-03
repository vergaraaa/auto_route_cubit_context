import 'package:auto_route_cubit_context/core/models/models.dart';

class UserRepository {
  Future<User> getUser() async {
    await Future.delayed(const Duration(seconds: 1));
    return const User(id: 'usr_123', name: 'Mario Rossi', mobile: '555-1234');
  }
}
