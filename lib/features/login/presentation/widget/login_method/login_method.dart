import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class LoginMethod extends StatelessWidget {
  const LoginMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: Container(height: 1, color: AppPropertyColor.grey)),
            const SizedBox(width: 20),
            Text("Or", style: lv1TextStyle),
            const SizedBox(width: 20),
            Expanded(child: Container(height: 1, color: AppPropertyColor.grey)),
          ],
        ),
        const SizedBox(height: 20),
        CustomButton(
          moreRadius: true,
          backgroundColor: AppPropertyColor.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/google.png", height: 40),
              const SizedBox(width: 20),
              Text("Masuk Dengan Google", style: lv1TextStyle),
            ],
          ),
        ),
        const SizedBox(height: 20),
        CustomButton(
          moreRadius: true,
          backgroundColor: AppPropertyColor.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/facebook.png", height: 40),
              const SizedBox(width: 20),
              Text("Masuk Dengan Facebook", style: lv1TextStyle),
            ],
          ),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Don't have Account?", style: lv1TextStyle),
            const SizedBox(width: 10),
            CustomButton(
              backgroundColor: AppPropertyColor.white,
              child: Text("Sign-Up", style: lv1TextStylePrimaryPrice),
            ),
          ],
        ),
      ],
    );
  }
}
