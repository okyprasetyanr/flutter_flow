// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/dashboard/data/dummy/dummy_saving_for.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SavingForContent extends StatelessWidget {
  const SavingForContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dummySavingFor().length,
      itemBuilder: (context, index) {
        final dataSaving = dummySavingFor()[index];
        return Card(
          color: AppPropertyColor.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Image.asset(
                  dataSaving.reach
                      ? "assets/success_dartboard.png"
                      : "assets/miss_dartboard.png",
                  height: 40,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(dataSaving.dreamName, style: lv1TextStyleBold),
                      const SizedBox(height: 5),
                      Text(
                        "${formatPriceRp(dataSaving.dreamCollected)} / ${formatPriceRp(dataSaving.dreamPrice)}",
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: dataSaving.percent / 100,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(10),
                              backgroundColor: AppPropertyColor.white,
                              color: AppPropertyColor.primary,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Text(
                            "${dataSaving.percent}%",
                            style: lv05TextStyleBold,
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
      },
    );
  }
}
