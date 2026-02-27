import 'package:uniridda/features/data/models/auth_model.dart';

abstract class AuthRepo {
  Future<String?> signup(String username, String email, String password);
  Future<String?> login(String email, String password);
  Future<String?> logout();
  Future<AuthModel?> currentUser();
  Future<String?> googleSignup();
  Future<String?> googleLogin();
}
