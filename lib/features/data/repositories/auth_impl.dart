import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:uniridda/features/data/models/auth_model.dart';
import 'package:uniridda/features/domain/repositories/auth_repo.dart';

class AuthImpl implements AuthRepo {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn sign = GoogleSignIn.instance;
  @override
  Future<String?> signup(String username, String email, String password) async {
    try {
      final UserCredential userData = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userData.user;
      if (user == null) return 'not found';
      final data = AuthModel(
        id: user.uid,
        username: username,
        email: email,
        createAt: DateTime.now().toString(),
        role: 'user',
      );
      await db.collection('authUser').doc(data.id).set(data.toMap());
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  @override
  Future<String?> login(String email, String password) async {
    try {
      final userData = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userData.user == null) return 'not found';
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  @override
  Future<String?> logout() async {
    try {
      await auth.signOut();
      await sign.signOut();
      return 'Successfull';
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  @override
  Future<AuthModel?> currentUser() async {
    final user = auth.currentUser;
    if (user == null) return null;
    final id = await db.collection('authUser').doc(user.uid).get();
    return AuthModel.fromMap(id.data()!);
  }

  @override
  Future<String?> googleSignup() async {
    try {
      await sign.initialize(serverClientId: dotenv.env['SERVICE_CLIENT_ID']!);
      final GoogleSignInAccount account = await sign.authenticate();

      final GoogleSignInAuthentication googleAuth = account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final UserCredential userData = await auth.signInWithCredential(
        credential,
      );
      if (userData.additionalUserInfo!.isNewUser) {
        final user = userData.user;
        if (user == null) return 'not found';
        final data = AuthModel(
          id: user.uid,
          username: 'new user',
          email: user.email!,
          createAt: DateTime.now().toString(),
          role: 'user',
        );
        await db.collection('authUser').doc(data.id).set(data.toMap());
          return null;
      }

    return 'email-already-in-use';
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  @override
  Future<String?> googleLogin() async {
    try {
      await sign.initialize(serverClientId: dotenv.env['SERVICE_CLIENT_ID']!);
      final GoogleSignInAccount account = await sign.authenticate();

      final GoogleSignInAuthentication googleAuth = account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final UserCredential userData = await auth.signInWithCredential(
        credential,
      );
      if (userData.additionalUserInfo!.isNewUser) {
        return "don't have account";
      }

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }
}
