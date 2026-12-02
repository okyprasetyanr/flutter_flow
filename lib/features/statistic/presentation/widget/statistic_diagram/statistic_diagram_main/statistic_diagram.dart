import 'package:flutter/material.dart';
import 'package:flutter_flow/features/statistic/presentation/widget/statistic_diagram/diagram_chart/diagram_chart.dart';

class StatisticDiagram extends StatefulWidget {
  const StatisticDiagram({super.key});

  @override
  State<StatisticDiagram> createState() => _StatisticDiagramState();
}

class _StatisticDiagramState extends State<StatisticDiagram> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [DiagramChart()]);
  }
}
