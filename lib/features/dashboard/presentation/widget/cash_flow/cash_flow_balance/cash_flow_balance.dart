import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class CashFlowBalance extends StatelessWidget {
  const CashFlowBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: AppPropertyColor.secondPrimary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Balance", style: lv1TextStyleWhiteBold),
                InkWell(
                  child: Icon(
                    Icons.visibility,
                    color: AppPropertyColor.white,
                    size: 26,
                  ),
                ),
              ],
            ),
            Text("Rp ${"5.250.000"}", style: titleTextStyle2White),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.arrow_upward_rounded,
                  color: AppPropertyColor.white,
                ),
                const SizedBox(width: 10),
                Text("${"12%"} from last month", style: lv1TextStyleWhiteBold),
                Spacer(),
                Image.asset("assets/trend_up_white.png", height: 50),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
