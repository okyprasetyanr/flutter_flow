// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/dashboard/domain/model/model_saving_for.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SavingContent extends StatelessWidget {
  final ModelSaving dataSaving;
  final bool unique;
  const SavingContent({
    super.key,
    required this.dataSaving,
    this.unique = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(unique ? 40 : 20),
      ),
      color: AppPropertyColor.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Image.asset(
              dataSaving.reach
                  ? "assets/success_dartboard.png"
                  : "assets/miss_dartboard.png",
              height: unique ? 90 : 50,
            ),
            SizedBox(width: unique ? 20 : 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dataSaving.dreamName,
                    style: unique ? lv2TextStyleBold : lv1TextStyleBold,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${formatPriceRp(dataSaving.dreamCollected)} / ${formatPriceRp(dataSaving.dreamPrice)}",
                    style: unique ? lv1TextStyleBold : lv1TextStyle,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: dataSaving.percent / 100,
                          minHeight: unique ? 15 : 10,
                          borderRadius: BorderRadius.circular(10),
                          backgroundColor: AppPropertyColor.white,
                          color: AppPropertyColor.primary,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        "${dataSaving.percent}%",
                        style: unique ? lv1TextStyleBold : lv05TextStyleBold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
