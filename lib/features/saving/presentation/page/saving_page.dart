import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_saving_for.dart';
import 'package:flutter_flow/features/shared/widget/saving/saving_content/saving_for_content.dart';
import 'package:flutter_flow/features/shared/widget/saving/saving_list_main/saving_list_main.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SavingPage extends StatefulWidget {
  const SavingPage({super.key});

  @override
  State<SavingPage> createState() => _SavingPageState();
}

class _SavingPageState extends State<SavingPage> {
  final dataSaving = dummySavingFor().first;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Don't be wasteful if you want to save money. 😉",
          style: lv2TextStyleBold,
        ),
        const SizedBox(height: 10),
        SavingContent(dataSaving: dataSaving, unique: true),
        const SizedBox(height: 10),
        Expanded(child: SavingListMain()),
        CustomButton(
          moreRadius: true,
          backgroundColor: AppPropertyColor.primary,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_rounded,
                  size: 30,
                  color: AppPropertyColor.white,
                ),
                const SizedBox(width: 10),
                Text("Add Saving", style: lv2TextStyleBoldWhite),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
