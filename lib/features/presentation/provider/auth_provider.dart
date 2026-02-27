import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uniridda/features/presentation/controller/auth_notifier.dart';


final authProvider = StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier();
});

final visibleProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});