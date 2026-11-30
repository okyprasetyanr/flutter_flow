import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/domain/model/model_budget_category.dart';

class DonutChartPainter extends CustomPainter {
  final List<ModelBudgetCategory> categories;
  final double strokeWidth;

  DonutChartPainter({required this.categories, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // start from top
    double startAngle = -math.pi / 2;

    for (final category in categories) {
      final sweepAngle = (category.percentage / 100) * 2 * math.pi;

      final paint = Paint()
        ..color = category.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant DonutChartPainter oldDelegate) =>
      oldDelegate.categories != categories ||
      oldDelegate.strokeWidth != strokeWidth;
}
