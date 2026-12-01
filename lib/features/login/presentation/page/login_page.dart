import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/login/presentation/widget/decortaion/login_decoration.dart';
import 'package:flutter_flow/features/transaction/presentation/page/transaction_page.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/common_widget/text_field/custom_text_field.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Builder(
        builder: (context) {
          // Calculating the full height of the screen based on the screen's physical aspect ratio (excluding the keyboard)
          final view = View.of(context);
          final double aspectRatio =
              view.physicalSize.height / view.physicalSize.width;
          final double fullHeight =
              AppPropertySizeDisplay.sizeDisplay * aspectRatio;

          return OverflowBox(
            minHeight: fullHeight,
            maxHeight: fullHeight,
            alignment: Alignment
                .topCenter, // Lock the position from the top so that the bottom section is not pushed upward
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
                        Center(child: Image.asset("assets/logo.png", scale: 3)),
                        const SizedBox(height: 70),

                        Text("Selamat Datang!", style: titleTextStyle),
                        Text(
                          "Masuk untuk melanjutkan",
                          style: lv1TextStyleBold,
                        ),
                        const SizedBox(height: 30),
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
                              MaterialPageRoute(
                                builder: (context) => const TransactionPage(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: AppPropertyColor.grey,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Text("Or", style: lv1TextStyle),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Container(
                                height: 1,
                                color: AppPropertyColor.grey,
                              ),
                            ),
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
                              Text(
                                "Masuk Dengan Facebook",
                                style: lv1TextStyle,
                              ),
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
                              child: Text(
                                "Sign-Up",
                                style: lv1TextStylePrimaryPrice,
                              ),
                            ),
                          ],
                        ),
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
    );
  }
}
