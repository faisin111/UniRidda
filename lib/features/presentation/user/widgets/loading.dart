import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uniridda/features/presentation/user/widgets/circle_animation.dart';

class Loading extends ConsumerWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor:    const Color.fromARGB(255, 17, 251, 255),
      body: Center(child: CircleAnimation(width: 80, speed: 3),),
    );
  }
}