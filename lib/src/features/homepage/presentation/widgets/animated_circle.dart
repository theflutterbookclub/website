import 'package:flutter/material.dart';
import 'package:tfbc/src/core/ui/ui.dart';

class AnimatedCircle extends StatefulWidget {
  final bool filled;
  const AnimatedCircle({super.key, this.filled = false});

  @override
  State<AnimatedCircle> createState() => _AnimatedCircleState();
}

class _AnimatedCircleState extends State<AnimatedCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat(reverse: true);
    animation = Tween<double>(
      begin: 1.0,
      end: 1.8,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: animation,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: widget.filled ? null : Border.all(color: AppColors.secondary.withValues(alpha: 0.1)),
          color: widget.filled ? AppColors.secondary.withValues(alpha: 0.1) : null,
        ),
      ),
    );
  }
}

