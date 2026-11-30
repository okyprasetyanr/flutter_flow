import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/login/presentation/page/login_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          // Get Original DPI size
          final mediaQuery = MediaQuery.of(context);
          final double aspectRatio =
              mediaQuery.size.height / mediaQuery.size.width;

          // Calculate a proportional height so that there is no empty space or cropping.
          final double targetHeight =
              AppPropertySizeDisplay.sizeDisplay * aspectRatio;

          return FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: AppPropertySizeDisplay.sizeDisplay,
              height: targetHeight,
              // Update the MediaQuery data within it so that dialogs, the keyboard, and bottom sheets remain precise.
              child: MediaQuery(
                data: mediaQuery.copyWith(
                  size: Size(AppPropertySizeDisplay.sizeDisplay, targetHeight),
                ),
                child: child!,
              ),
            ),
          );
        },
        home: Scaffold(body: LoginPage()),
      ),
    );
  }
}
