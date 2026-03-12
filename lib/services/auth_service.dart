import '../models/user_model.dart';

class AuthService {
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 3));

    if (email == "parent@test.com") {
      return UserModel(id: "1", name: "Parent User", role: "parent");
    }

    if (email == "student@test.com") {
      return UserModel(id: "2", name: "Student User", role: "student");
    }

    if (email == "mentor@test.com") {
      return UserModel(id: "3", name: "Mentor User", role: "mentor");
    }

    return null;
  }
}
