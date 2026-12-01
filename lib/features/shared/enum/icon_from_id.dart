import 'package:flutter/material.dart';

enum EnumIconFromId { food, gas, mobileData, holiday, other }

extension EnumIconFromIdX on EnumIconFromId {
  static EnumIconFromId fromServer(String value) =>
      EnumIconFromId.values.firstWhere((element) => element.name == value);
  Image get icon {
    switch (this) {
      case EnumIconFromId.food:
        return Image.asset("assets/food.png");
      case EnumIconFromId.gas:
        return Image.asset("assets/gas.png");
      case EnumIconFromId.mobileData:
        return Image.asset("assets/mobile_data.png");
      case EnumIconFromId.holiday:
        return Image.asset("assets/holiday.png");
      case EnumIconFromId.other:
        return Image.asset("assets/other.png");
    }
  }
}
