import 'dart:ui';

import 'package:flutter_flow/features/dashboard/domain/model/model_budget_category.dart';

List<ModelBudgetCategory> dummyCategories() {
  return [
    ModelBudgetCategory('Makan', 35, const Color(0xFF169B48)),
    ModelBudgetCategory('Transportasi', 20, const Color(0xFF9B59B6)),
    ModelBudgetCategory('Hiburan', 15, const Color(0xFFF38B1C)),
    ModelBudgetCategory('Lainnya', 30, const Color(0xFFB5A989)),
  ];
}
