import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CircleAnimation extends ConsumerStatefulWidget {
  final double width;
  final int speed;
  const CircleAnimation({super.key, required this.width,required this.speed});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CircleAnimationState();
}

class _CircleAnimationState extends ConsumerState<CircleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.speed),
    )..repeat();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RotationTransition(
        turns: controller,
        child: Image.asset("assets/tier.png", width: widget.width),
      ),
    );
  }
}
