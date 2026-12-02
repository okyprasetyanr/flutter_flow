import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/shared/widget/summary/summary_main/summary_main.dart';
import 'package:flutter_flow/features/statistic/presentation/widget/statistic_diagram/diagram_chart/diagram_chart.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class StatisticDiagram extends StatefulWidget {
  const StatisticDiagram({super.key});

  @override
  State<StatisticDiagram> createState() => _StatisticDiagramState();
}

class _StatisticDiagramState extends State<StatisticDiagram> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DiagramChart(),
        const SizedBox(height: 20),
        SummaryMain(),
        const SizedBox(height: 20),
        Expanded(
          child: CustomButton(
            moreRadius: true,
            backgroundColor: AppPropertyColor.primary,
            onPressed: () => (),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.savings_rounded,
                  color: AppPropertyColor.white,
                  size: 50,
                ),
                const SizedBox(width: 20),
                Text(
                  "You actually have some savings—\nclick here!",
                  style: lv2TextStyleLightBoldWhite,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
