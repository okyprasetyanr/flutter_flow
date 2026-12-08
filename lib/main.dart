import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/login/presentation/page/login_page.dart';
import 'package:flutter_flow/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance;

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
          final mediaQuery = MediaQuery.of(context);

          final double aspectRatio =
              mediaQuery.size.height / mediaQuery.size.width;

          final double targetHeight =
              AppPropertySizeDisplay.sizeDisplay * aspectRatio;

          return FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: AppPropertySizeDisplay.sizeDisplay,
              height: targetHeight,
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
