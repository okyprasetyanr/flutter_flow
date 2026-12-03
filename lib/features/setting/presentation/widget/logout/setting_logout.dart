import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SettingLogout extends StatelessWidget {
  const SettingLogout({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      moreRadius: true,
      backgroundColor: AppPropertyColor.red,
      onPressed: () => (),
      child: Row(
        children: [
          Icon(Icons.logout_rounded, color: AppPropertyColor.white),
          Text("Logout", style: lv2TextStyleBoldWhite),
        ],
      ),
    );
  }
}
