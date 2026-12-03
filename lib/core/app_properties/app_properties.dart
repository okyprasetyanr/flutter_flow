import 'package:flutter/material.dart';

class AppPropertyColor {
  static const Color primary = Color.fromARGB(249, 110, 161, 111);
  static const Color primaryLight1 = Color.fromARGB(248, 184, 245, 184);
  static const Color primaryLight2 = Color.fromARGB(248, 136, 202, 136);
  static const Color primaryLight3 = Color.fromARGB(248, 171, 235, 171);
  static const Color primaryMoreLight = Color.fromARGB(248, 243, 255, 243);
  static const Color red = Color.fromARGB(248, 245, 51, 51);
  static const Color secondPrimary = Color.fromARGB(255, 255, 154, 72);
  static const Color secondPrimaryLight = Color.fromARGB(255, 255, 223, 196);
  static const Color white = Color.fromARGB(255, 255, 255, 255);
  static const Color black = Color.fromARGB(255, 0, 0, 0);
  static const Color blackLight = Color.fromARGB(66, 0, 0, 0);
  static const Color greyLight = Color.fromARGB(255, 226, 226, 226);
  static const Color grey = Color.fromARGB(255, 117, 117, 117);
  static const Color transparent = Color.fromARGB(0, 0, 0, 0);
  static const Color green = Color.fromARGB(225, 76, 1775, 80);
  static const Color blue = Color.fromARGB(224, 66, 126, 255);
}

class AppPropertyText {
  static const String appName = "Ringkas Flow";
}

class AppPropertySizeDisplay {
  static const double sizeDisplay = 500;
}

class AppPropertyBorderRadius {
  static final rounded10 = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );

  static final buttonShape = WidgetStatePropertyAll<OutlinedBorder>(rounded10);
}
