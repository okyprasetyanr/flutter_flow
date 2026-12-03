import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/add_transaction/presentation/page/add_transaction_page.dart';
import 'package:flutter_flow/features/shared/footer/presentation/footer.dart';
import 'package:flutter_flow/features/shared/header/presentation/header.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({super.key});

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPropertyColor.white,
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Header(),
            const SizedBox(height: 10),
            Expanded(child: AddTransactionPage()),
            Footer(),
          ],
        ),
      ),
    );
  }
}
