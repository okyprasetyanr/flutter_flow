import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class CashFlowIncomeExpense extends StatelessWidget {
  const CashFlowIncomeExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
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
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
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
    );
  }
}
