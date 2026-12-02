import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/domain/model/model_budget_category.dart';
import 'package:flutter_flow/features/shared/widget/summary/summary_donut_chart/donut_chart_painter/donut_chart_painter.dart';

class SummaryDonutChart extends StatelessWidget {
  final List<ModelBudgetCategory> categories;
  const SummaryDonutChart({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(130, 130),
            painter: DonutChartPainter(categories: categories, strokeWidth: 18),
          ),
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '72%',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Sisa Budget',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
