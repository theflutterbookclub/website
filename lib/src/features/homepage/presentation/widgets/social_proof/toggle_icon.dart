import 'package:animated_switcher_plus/animated_switcher_plus.dart';
import 'package:flutter/material.dart';

class ToggleIcon extends StatefulWidget {
  final Color color;
  final IconData solid, outlined;
  final VoidCallback onTap;

  const ToggleIcon({
    super.key,
    required this.color,
    required this.solid,
    required this.onTap,
    required this.outlined,
  });

  @override
  State<ToggleIcon> createState() => _ToggleIconState();
}

class _ToggleIconState extends State<ToggleIcon> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => hovering = true),
        onExit: (_) => setState(() => hovering = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedSwitcherPlus.revealCircular(
          duration: Duration(milliseconds: 300),
          switchInCurve: Curves.fastOutSlowIn,
          switchOutCurve: Curves.easeOut,
          child: Icon(
            hovering ? widget.solid : widget.outlined,
            key: ValueKey(hovering),
            color: widget.color,
            size: 28,
          ),
        ),
      ),
    );
  }
}
