import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/summary/summary_donut_chart/summary_donut_chart.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/summary/summary_legends/summary_legends.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SummaryMain extends StatelessWidget {
  const SummaryMain({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Summary", style: lv2TextStyleBold),
              InkWell(
                onTap: () => (),
                child: Text("Check detail >", style: lv1TextStylePrimary),
              ),
            ],
          ),
          Expanded(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 2,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 1. Left-side: Donut Chart
                    Expanded(child: SummaryDonutChart()),
                    const SizedBox(width: 24),

                    // 2. Right-side: Legends
                    Expanded(child: SummaryLegends()),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
