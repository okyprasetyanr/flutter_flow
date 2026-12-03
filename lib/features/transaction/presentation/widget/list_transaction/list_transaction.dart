import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/core/dummy/transaction_dummy.dart';
import 'package:flutter_flow/features/shared/enum/icon_from_id.dart';
import 'package:flutter_flow/features/transaction/domain/enum/type_transaction.dart';
import 'package:flutter_flow/features/transaction/domain/model/model_transaction.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/helper/helper_date/helper_date_convert/helper_date_convert.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class ListTransaction extends StatefulWidget {
  const ListTransaction({super.key});

  @override
  State<ListTransaction> createState() => _ListTransactionState();
}

class _ListTransactionState extends State<ListTransaction> {
  List<ModelTransaction> transactionList = TransactionDummy.transaction
      .map((e) => ModelTransaction.fromJson(data: e as Map<String, dynamic>))
      .toList();
  String dateAssemble = HelperDateConvert.getDate(null);
  bool showDate = true;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: transactionList.length,
      itemBuilder: (context, index) {
        final dataTransaction = transactionList[index];
        final date = HelperDateConvert.getDate(dataTransaction.date);
        if (date != dateAssemble) {
          dateAssemble = date;
          showDate = true;
        } else {
          showDate = false;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showDate) ...[
              const SizedBox(height: 20),
              Text(
                "${HelperDateConvert.getToday(dataTransaction.date) ? "Hari ini," : ""} ${HelperDateConvert.toDisplayUI(date: dataTransaction.date, withMinute: false)}",
                style: lv2TextStyleLightBold,
                textAlign: TextAlign.start,
              ),

              const Divider(color: AppPropertyColor.greyLight, height: 1),
            ],
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 50,
                    width: 50,
                    child: dataTransaction.iconId.icon,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              dataTransaction.title,
                              style: lv1TextStyleBold,
                            ),
                            Text(
                              "${dataTransaction.type == EnumTypeTransaction.expense ? "-" : "+"}${formatPriceRp(dataTransaction.amount)}",
                              style:
                                  dataTransaction.type ==
                                      EnumTypeTransaction.expense
                                  ? lv1TextStyleBoldRed
                                  : lv1TextStyleBoldPrimary,
                              textAlign: TextAlign.right,
                            ),
                          ],
                        ),
                        Text(dataTransaction.categoryName, style: lv1TextStyle),
                        Text(
                          HelperDateConvert.getHour(dataTransaction.date),
                          style: lv05TextStyle,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
