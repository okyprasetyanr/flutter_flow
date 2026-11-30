import 'package:flutter/material.dart';

class AnimationBounce extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const AnimationBounce({super.key, required this.child, required this.onTap});

  @override
  State<AnimationBounce> createState() => _AnimationBounce();
}

class _AnimationBounce extends State<AnimationBounce>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    // Mengatur skala dari 1.0 (normal) ke 0.95 (mengecil)
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose(); // Wajib di-dispose agar tidak memory leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Metode build() ini HANYA dipanggil 1x seumur hidup widget!
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _controller.forward(), // Jalankan animasi mengecil
      onTapUp: (_) {
        _controller.reverse(); // Kembalikan ke ukuran semula
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
    );
  }
}
