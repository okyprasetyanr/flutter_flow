import 'package:flutter/material.dart';

enum EnumCategory { food, gas, mobileData, holiday, other }

extension EnumCategoryX on EnumCategory {
  static EnumCategory fromServer(String value) =>
      EnumCategory.values.firstWhere((element) => element.name == value);
  Image get icon {
    switch (this) {
      case EnumCategory.food:
        return Image.asset("assets/food.png");
      case EnumCategory.gas:
        return Image.asset("assets/gas.png");
      case EnumCategory.mobileData:
        return Image.asset("assets/mobile_data.png");
      case EnumCategory.holiday:
        return Image.asset("assets/holiday.png");
      case EnumCategory.other:
        return Image.asset("assets/other.png");
    }
  }
}
