import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/saving_for/saving_for_content/saving_for_content.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SavingForMain extends StatelessWidget {
  const SavingForMain({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Saving for", style: lv2TextStyleBold),
        const SizedBox(height: 10),
        Expanded(child: SavingForContent()),
      ],
    );
  }
}
