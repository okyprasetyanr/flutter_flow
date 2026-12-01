import 'package:flutter/material.dart';
import 'package:flutter_flow/features/transaction/domain/enum/filter_menu.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/transaction_filter/card_filter/card_layout.dart';

class TransactionFilterMenu extends StatefulWidget {
  const TransactionFilterMenu({super.key});

  @override
  State<TransactionFilterMenu> createState() => _TransactionFilterMenu();
}

class _TransactionFilterMenu extends State<TransactionFilterMenu> {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(30),
      ),
      child: Row(
        children: [
          CardFilter(filterMenu: EnumFilterMenu.all),
          CardFilter(filterMenu: EnumFilterMenu.income),
          CardFilter(filterMenu: EnumFilterMenu.expense),
        ],
      ),
    );
  }
}
