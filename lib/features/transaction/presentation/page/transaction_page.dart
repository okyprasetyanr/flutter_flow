import 'package:flutter/material.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/list_transaction/list_transaction.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/transaction_filter/transaction_filter_menu.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TransactionFilterMenu(),
          const SizedBox(height: 20),
          Expanded(child: ListTransaction()),
        ],
      ),
    );
  }
}
