import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/main_menu/presentation/page/main_menu_page.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/common_widget/text_field/custom_text_field.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomTextField(
          labelVisibility: false,
          label: "Username",
          moreRadius: true,
          prefix: Icon(Icons.person_rounded),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          labelVisibility: false,
          label: "Password",
          moreRadius: true,
          password: true,
          visiblepass: true,
          prefix: Icon(Icons.password_rounded),
          changeVisiblePass: (value) => {},
        ),
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Checkbox(
                    value: false,
                    onChanged: (value) => (),
                    checkColor: AppPropertyColor.primary,
                  ),
                  Text("Remember Me", style: lv05TextStyle),
                ],
              ),
            ),
            Text("Forgot Password?", style: lv05TextStyleBold),
          ],
        ),
        const SizedBox(height: 25),
        Center(
          child: CustomButton(
            backgroundColor: AppPropertyColor.primary,
            child: Text("Sign-In", style: lv2TextStyleWhite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MainMenuPage()),
            ),
          ),
        ),
      ],
    );
  }
}
