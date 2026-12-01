import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_category.dart';

class SummaryLegends extends StatelessWidget {
  const SummaryLegends({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dummyCategories().length,
      itemBuilder: (context, index) {
        final dataCategory = dummyCategories()[index];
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
