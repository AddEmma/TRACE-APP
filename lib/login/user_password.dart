// import 'package:trace_app/screens/register_entity_next_screen.dart';

class UserPassword {
  final String username;
  final String password;

  UserPassword({required this.username, required this.password});
}

final List<UserPassword> dummyUserList = [
  UserPassword(username: 'coded', password: '12345'),
  UserPassword(username: 'Emmanuel Addae', password: '1'),
  UserPassword(username: 'Emmanuel', password: '1'),
  UserPassword(username: '11111', password: '11111'),
];

UserPassword? authenticateUserPassword(
  String inputUsername,
  String inputPassword,
) {
  final username = inputUsername.trim();
  final userpassword = inputPassword.trim();

  for (var user in dummyUserList) {
    if (user.username == username && user.password == userpassword) {
      return user;
    }
  }
  return null;
}
