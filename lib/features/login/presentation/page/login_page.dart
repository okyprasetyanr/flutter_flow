import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/login/presentation/widget/login_decoration/login_decoration.dart';
import 'package:flutter_flow/features/login/presentation/widget/login_form/login_form.dart';
import 'package:flutter_flow/features/login/presentation/widget/login_method/login_method.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocListener(
      listener: (context, state) {},
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Builder(
          builder: (context) {
            final view = View.of(context);
            final double aspectRatio =
                view.physicalSize.height / view.physicalSize.width;
            final double fullHeight =
                AppPropertySizeDisplay.sizeDisplay * aspectRatio;

            return OverflowBox(
              minHeight: fullHeight,
              maxHeight: fullHeight,
              alignment: Alignment.topCenter,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: IgnorePointer(
                      child: RepaintBoundary(child: LoginDecoration()),
                    ),
                  ),
                  SafeArea(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 40,
                        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Image.asset("assets/logo.png", scale: 3),
                          ),
                          const SizedBox(height: 70),
                          Text("Welcome!", style: titleTextStyle),
                          Text("Login to Continue", style: lv1TextStyleBold),
                          const SizedBox(height: 30),
                          LoginForm(
                            userNameController: userNameController,
                            passwordController: passwordController,
                          ),
                          const SizedBox(height: 20),
                          LoginMethod(),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 0,
                    right: 0,
                    child: Text(
                      "v1.0.0\nPowered by Adinda, biar seneng, aowkoakwoaw",
                      style: lv05TextStyle,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
