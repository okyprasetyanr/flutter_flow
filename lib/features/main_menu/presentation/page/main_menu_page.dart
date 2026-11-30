import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/main_menu/domain/model/model_saving_for.dart';
import 'package:flutter_flow/features/shared/header/presentation/header.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  @override
  Widget build(BuildContext context) {
    final List<BudgetCategory> categories = [
      BudgetCategory('Makan', 35, const Color(0xFF169B48)),
      BudgetCategory('Transportasi', 20, const Color(0xFF9B59B6)),
      BudgetCategory('Hiburan', 15, const Color(0xFFF38B1C)),
      BudgetCategory('Lainnya', 30, const Color(0xFFB5A989)),
    ];

    final List<ModelSavingFor> saving = [
      ModelSavingFor(
        dreamName: "Mobil",
        dreamPrice: 200000000,
        dreamCollected: 200000000,
        percent: formatPercent(priceA: 200000000, priceB: 200000000),
        reach: true,
      ),
      ModelSavingFor(
        dreamName: "Motor",
        dreamPrice: 92000000,
        dreamCollected: 35000000,
        percent: formatPercent(priceA: 35000000, priceB: 92000000),
        reach: false,
      ),
    ];

    return Scaffold(
      backgroundColor: AppPropertyColor.white,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Header(),
            const SizedBox(height: 20),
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
            const SizedBox(height: 20),
            Row(
              children: [
                Card(
                  color: AppPropertyColor.white,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppPropertyColor.primary.withValues(
                              alpha: 0.2,
                            ),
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
            const SizedBox(height: 30),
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
                        child: Text(
                          "Check detail >",
                          style: lv1TextStylePrimary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // 1. Bagian Kiri: Donut Chart + Teks Tengah
                        SizedBox(
                          width: 130,
                          height: 130,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                size: const Size(130, 130),
                                painter: _DonutChartPainter(
                                  categories: categories,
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

                        // 2. Bagian Kanan: Daftar Legenda
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: categories.map((item) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Row(
                                  children: [
                                    // Indikator kotak membulat (rounded square)
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: item.color,
                                        borderRadius: BorderRadius.circular(
                                          3.5,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    // Nama kategori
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
                                    // Persentase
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
                ],
              ),
            ),
            Text("Saving for", style: lv2TextStyleBold),
            const SizedBox(height: 10),
            Expanded(
              child: Card(
                color: AppPropertyColor.white,
                child: ListView.builder(
                  itemCount: saving.length,
                  itemBuilder: (context, index) {
                    final dataSaving = saving[index];
                    return Row(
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
                              Text(
                                dataSaving.dreamName,
                                style: lv1TextStyleBold,
                              ),
                              Text(
                                "${formatPriceRp(dataSaving.dreamCollected)} / ${formatPriceRp(dataSaving.dreamPrice)}",
                              ),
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
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BudgetCategory {
  final String name;
  final double percentage;
  final Color color;

  BudgetCategory(this.name, this.percentage, this.color);
}

class _DonutChartPainter extends CustomPainter {
  final List<BudgetCategory> categories;
  final double strokeWidth;

  _DonutChartPainter({required this.categories, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Mulai menggambar dari arah jam 12 (-pi / 2)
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
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.categories != categories ||
      oldDelegate.strokeWidth != strokeWidth;
}
