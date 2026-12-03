import 'package:flutter/material.dart';

class AnimationBounce extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  final bool pop;

  const AnimationBounce({
    super.key,
    required this.onTap,
    required this.child,
    this.pop = true,
  });

  @override
  State<AnimationBounce> createState() => _AnimationBounceState();
}

class _AnimationBounceState extends State<AnimationBounce>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.pop ? 1.2 : 0.8,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) {
        _controller.forward();
      },
      onTapUp: (_) async {
        widget.onTap();
        if (_controller.isAnimating) {
          await _controller.forward();
        }
        if (mounted) {
          _controller.reverse();
        }
      },
      onTapCancel: () {
        _controller.reverse();
      },
      child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
    );
  }
}
