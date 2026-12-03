import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/add_transaction/presentation/widget/form_transaction/form_transaction.dart';
import 'package:flutter_flow/features/add_transaction/presentation/widget/save_transaction/save_transaction.dart';
import 'package:flutter_flow/shared/helper/text_field_formater_amount/text_field_formater_amount.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final amountController = TextEditingController();
  final noteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              color: AppPropertyColor.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Card(
                      color: AppPropertyColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          "Expense",
                          style: lv2TextStyleBold,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Card(
                      color: AppPropertyColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          "Income",
                          style: lv2TextStyleBold,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              style: titleTextStyleAmount,
              keyboardType: TextInputType.number,
              controller: amountController,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                TextFieldFormaterAmount(),
              ],
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade200,
                isDense: true,
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: AppPropertyColor.primary,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                contentPadding: const EdgeInsets.all(30),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                hint: Text("0", style: titleTextStyleAmountHint),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text("Rp", style: titleTextStyleAmount),
                  ),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 15, top: 5, bottom: 5),
                  child: Text(",00", style: titleTextStyleAmount),
                ),
              ),
            ),
            Expanded(child: FormTransaction(noteController: noteController)),
            const SizedBox(height: 20),
            SaveTransaction(),
          ],
        ),
      ),
    );
  }
}
