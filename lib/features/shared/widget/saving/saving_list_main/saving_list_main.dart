import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_saving_for.dart';
import 'package:flutter_flow/features/shared/widget/saving/saving_content/saving_for_content.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SavingListMain extends StatelessWidget {
  const SavingListMain({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Saving", style: lv2TextStyleBold),
        const SizedBox(height: 5),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 10),
            itemCount: dummySavingFor().length,
            itemBuilder: (context, index) {
              return SavingContent(dataSaving: dummySavingFor()[index]);
            },
          ),
        ),
      ],
    );
  }
}
