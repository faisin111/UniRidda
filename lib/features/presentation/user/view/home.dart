import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uniridda/features/presentation/user/widgets/circle_animation.dart';
import 'package:uniridda/features/presentation/user/widgets/texts.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: text1(''),),
    );
  }
}