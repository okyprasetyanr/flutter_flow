import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_category.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_saving_for.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/donut_chart/donut_chart.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Card(
          color: AppPropertyColor.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total Balance", style: lv1TextStyle),
                    InkWell(child: Icon(Icons.visibility, size: 26)),
                  ],
                ),
                Text("Rp ${"5.250.000"}", style: titleTextStyle2),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.arrow_upward_rounded,
                      color: AppPropertyColor.black,
                    ),
                    const SizedBox(width: 10),
                    Text("${"12%"} from last month", style: lv1TextStyle),
                    Spacer(),
                    Image.asset("assets/trend_up.png", height: 50),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Card(
              elevation: 2,
              color: AppPropertyColor.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppPropertyColor.primary.withValues(alpha: 0.2),
                      ),
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        color: AppPropertyColor.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Income", style: lv1TextStyle),
                        Text("Rp ${"7.200.000"}", style: lv2TextStyleBold),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            Card(
              elevation: 2,
              color: AppPropertyColor.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppPropertyColor.red.withValues(alpha: 0.2),
                      ),
                      child: Icon(
                        Icons.arrow_downward_rounded,
                        color: AppPropertyColor.red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Expense", style: lv1TextStyle),
                        Text("Rp ${"1.950.000"}", style: lv2TextStyleBold),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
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
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 2,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      // 1. Left-side: Donut Chart
                      SizedBox(
                        width: 130,
                        height: 130,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(130, 130),
                              painter: DonutChartPainter(
                                categories: dummyCategories(),
                                strokeWidth: 18,
                              ),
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
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 24),

                      // 2. Right-side: Legends
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: dummyCategories().map((item) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  // rounded square indicator
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                      color: item.color,
                                      borderRadius: BorderRadius.circular(3.5),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  // Category Name
                                  Expanded(
                                    child: Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF334155),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  // Percentage
                                  Text(
                                    '${item.percentage.toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text("Saving for", style: lv2TextStyleBold),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.builder(
            itemCount: dummySavingFor().length,
            itemBuilder: (context, index) {
              final dataSaving = dummySavingFor()[index];
              return Card(
                color: AppPropertyColor.white,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Image.asset(
                        dataSaving.reach
                            ? "assets/success_dartboard.png"
                            : "assets/miss_dartboard.png",
                        height: 40,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(dataSaving.dreamName, style: lv1TextStyleBold),
                            const SizedBox(height: 5),
                            Text(
                              "${formatPriceRp(dataSaving.dreamCollected)} / ${formatPriceRp(dataSaving.dreamPrice)}",
                            ),
                            const SizedBox(height: 10),
                            LinearProgressIndicator(
                              value: dataSaving.percent / 100,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(10),
                              backgroundColor: AppPropertyColor.white,
                              color: AppPropertyColor.primary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
