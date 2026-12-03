import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/common_widget/button/custom_button.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SaveTransaction extends StatelessWidget {
  const SaveTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      backgroundColor: AppPropertyColor.primary,
      onPressed: () => (),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_rounded, size: 30, color: AppPropertyColor.white),
            const SizedBox(width: 20),
            Text("Save Transaction", style: lv2TextStyleBoldWhite),
          ],
        ),
      ),
    );
  }
}
