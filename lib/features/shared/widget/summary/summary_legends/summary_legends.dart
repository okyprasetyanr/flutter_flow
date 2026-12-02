import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/domain/model/model_budget_category.dart';

class SummaryLegends extends StatelessWidget {
  final List<ModelBudgetCategory> categories;
  const SummaryLegends({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final dataCategory = categories[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              // rounded square indicator
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: dataCategory.color,
                  borderRadius: BorderRadius.circular(3.5),
                ),
              ),
              const SizedBox(width: 10),
              // Category Name
              Text(
                dataCategory.name,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF334155),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              // Percentage
              Text(
                '${dataCategory.percentage.toInt()}%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
