import 'package:hive_flutter/hive_flutter.dart';
import 'package:task/model/user_model.dart';

class UserServices {
  final Box<User> userBox = Hive.box<User>('userBox');

  Future<void> addUser(User user) async {
    await userBox.add(user);
  }

  List<User> user() {
    return userBox.values.toList();
  }

  User? login(String username, String password) {
    for (var user in userBox.values) {
      if (user.username == username && user.password == password) {
        return user;
      }
    }
    return null;
  }
}
