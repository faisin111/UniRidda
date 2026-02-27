import 'package:flutter_riverpod/legacy.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:uniridda/features/data/models/auth_model.dart';
import 'package:uniridda/features/data/repositories/auth_impl.dart';

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false);
  final AuthImpl auth = AuthImpl();

  Future<String> signup(String username, String email, String password) async {
    state = true;
    final m = await auth.signup(username, email, password);
    state = false;
    if (m == null) {
      return 'Successfull';
    }

    switch (m) {
      case 'admin already exist':
        return 'admin already exist';
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'invalid-email':
        return 'Please enter a valid email address';
      case 'weak-password':
        return 'Password must be at least 6 characters';
      case 'operation-not-allowed':
        return 'Signup is currently disabled';
      case 'network-request-failed':
        return 'Check your internet connection';
      case 'Something went wrong. Please try again':
        return 'Something went wrong. Please try again';
      default:
        return 'Signup failed. Please try again';
    }
  }

  Future<String> login(String email, String password) async {
    state = true;
    final m = await auth.login(email, password);
    state = false;
    if (m == null) return 'Successfull';

    switch (m) {
      case 'user-not-found':
        return 'No account found with this email';
      case 'invalid-credential':
        return 'Invalid email or password';
      case 'invalid-email':
        return 'Please enter a valid email';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'too-many-requests':
        return 'Too many attempts. Try again later';
      case 'network-request-failed':
        return 'Check your internet connection';

      default:
        return 'Login failed. Please try again';
    }
  }

  Future<String> logout() async {
    state = true;
    final m = await auth.logout();
    state = false;
    return m!;
  }

  Future<AuthModel?> currentUser() async {
    state = true;
    final user = await auth.currentUser();
    state = false;
    return user;
  }

  Future<String> googleSignup() async {
    state = true;
    final m = await auth.googleSignup();
    state = false;
    if (m == null) {
      return 'Successfull';
    }
    switch (m) {
      case "don't have account":
        return "Please register account";
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'invalid-email':
        return 'Please enter a valid email address';
      case 'weak-password':
        return 'Password must be at least 6 characters';
      case 'operation-not-allowed':
        return 'Signup is currently disabled';
      case 'network-request-failed':
        return 'Check your internet connection';
      case 'Something went wrong. Please try again':
        return 'Something went wrong. Please try again';
      default:
        return 'Signup failed. Please try again';
    }
  }

  Future<String> googleLogin() async {
    state = true;
    final m = await auth.googleLogin();
    state = false;
    if (m == null) {
      return 'Successfull';
    }
    switch (m) {
      case "don't have account":
        return "Please register account";
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'invalid-email':
        return 'Please enter a valid email address';
      case 'weak-password':
        return 'Password must be at least 6 characters';
      case 'operation-not-allowed':
        return 'Signup is currently disabled';
      case 'network-request-failed':
        return 'Check your internet connection';
      case 'Something went wrong. Please try again':
        return 'Something went wrong. Please try again';
      default:
        return 'Login Failed. Please try again';
    }
  }
}
