// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/login/presentation/bloc/login_bloc/login_bloc.dart';
import 'package:flutter_flow/features/login/presentation/bloc/login_event/logic_event.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/common_widget/text_field/custom_text_field.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController userNameController;
  final TextEditingController passwordController;
  const LoginForm({
    super.key,
    required this.userNameController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomTextField(
          controller: userNameController,
          labelVisibility: false,
          label: "Username",
          moreRadius: true,
          prefix: Icon(Icons.person_rounded),
        ),
        const SizedBox(height: 25),
        CustomTextField(
          controller: passwordController,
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
            onPressed: () {
              context.read<LoginBloc>().add(
                LoginEventLogin(
                  userName: userNameController.text,
                  password: passwordController.text,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
