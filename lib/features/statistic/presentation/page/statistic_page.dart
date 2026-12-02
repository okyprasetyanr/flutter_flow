import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/shared/widget/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/features/statistic/presentation/widget/statistic_diagram/statistic_diagram_main/statistic_diagram.dart';
import 'package:flutter_flow/shared/helper/helper_date/helper_date_convert/helper_date_convert.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class StatisticPage extends StatefulWidget {
  const StatisticPage({super.key});

  @override
  State<StatisticPage> createState() => _StatisticPageState();
}

class _StatisticPageState extends State<StatisticPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimationBounce(
              onTap: () => (),
              pop: false,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppPropertyColor.white,
                  border: BoxBorder.all(
                    width: 1,
                    color: AppPropertyColor.greyLight,
                  ),
                ),
                child: Icon(Icons.arrow_back_ios_rounded),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppPropertyColor.white,
                  border: Border.all(
                    width: 1,
                    color: AppPropertyColor.greyLight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: AnimationBounce(
                  onTap: () => (),
                  child: Text(
                    HelperDateConvert.toDisplayUI(
                      date: DateTime(DateTime.now().year, DateTime.november),
                      monthOnly: true,
                    ),
                    style: lv2TextStyleLightBold,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            AnimationBounce(
              onTap: () => (),
              pop: false,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppPropertyColor.white,
                  border: BoxBorder.all(
                    width: 1,
                    color: AppPropertyColor.greyLight,
                  ),
                ),
                child: Icon(Icons.arrow_forward_ios_rounded),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Card(
          color: AppPropertyColor.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: AnimationBounce(
                  onTap: () => (),
                  pop: false,
                  child: Card(
                    color: AppPropertyColor.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        "Expense",
                        style: lv2TextStyleBold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: AnimationBounce(
                  onTap: () => (),
                  pop: false,
                  child: Card(
                    color: AppPropertyColor.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        "Income",
                        style: lv2TextStyleBold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppPropertyColor.red,
                  ),
                ),
                const SizedBox(width: 10),
                Text("Expense", style: lv1TextStyleBold),
              ],
            ),
            const SizedBox(width: 20),
            Row(
              children: [
                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppPropertyColor.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Text("Income", style: lv1TextStyleBold),
              ],
            ),
          ],
        ),
        const SizedBox(height: 5),
        Expanded(child: StatisticDiagram()),
      ],
    );
  }
}
