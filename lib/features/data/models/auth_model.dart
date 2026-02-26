

import 'package:uniridda/features/domain/entities/auth.dart';

class AuthModel extends Auth {
  AuthModel({
    required super.id,
    required super.username,
    required super.email,
    required super.createAt,
    required super.role,
  });

  factory AuthModel.fromMap(Map<String, dynamic> map) {
    return AuthModel(
      id: map['id'],
      username: map['username'],
      email: map['email'],
      createAt: map['create_At'],
      role: map['role'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'create_At': createAt,
      'role': role,
    };
  }
}
