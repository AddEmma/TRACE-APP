import 'package:trace_app/screens/register_entity_next_screen.dart';

class UserPassword {
  final String username;
  final String password;

  UserPassword({required this.username, required this.password});
}

final List<UserPassword> dummyUserList = [
  UserPassword(username: 'coded@sommalife.com', password: '12345'),
  UserPassword(username: 'emma@sommalife.com', password: 'Esomma.2025'),
  UserPassword(username: '11111', password: '11111'),
];

UserPassword? authenticateUserPassword(
  String inputUsername,
  String inputPasswrod,
) {
  final username = inputUsername.trim();
  final userpassword = inputPasswrod.trim();

  for (var user in dummyUserList) {
    if (user.username == username && user.password == userpassword) {
      return user;
    }
  }
  return null;
}
