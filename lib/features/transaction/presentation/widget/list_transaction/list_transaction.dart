import 'package:flutter/material.dart';
import 'package:flutter_flow/core/dummy/transaction_dummy.dart';
import 'package:flutter_flow/features/shared/enum/icon_from_id.dart';
import 'package:flutter_flow/features/transaction/domain/model/model_transaction.dart';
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

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: transactionList.length,
      itemBuilder: (context, index) {
        final dataTransaction = transactionList[index];
        final date = HelperDateConvert.getDate(dataTransaction.date);
        if (date != dateAssemble) {
          dateAssemble = date;
        }
        return Column(
          children: [
            if (date == dateAssemble)
              Text(
                HelperDateConvert.toDisplayUI(
                  date: dataTransaction.date,
                  withMinute: false,
                ),
              ),
            Row(
              children: [
                SizedBox(
                  height: 50,
                  width: 50,
                  child: dataTransaction.iconId.icon,
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    Text(dataTransaction.title, style: lv2TextStyleBold),
                    Text(dataTransaction.categoryName, style: lv1TextStyle),
                    Text(
                      HelperDateConvert.getHour(dataTransaction.date),
                      style: lv05TextStyle,
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
