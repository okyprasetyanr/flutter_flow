import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/list_transaction/list_transaction.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/search_and_option/search_and_option.dart';
import 'package:flutter_flow/features/transaction/presentation/widget/transaction_filter/transaction_filter_menu.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => (),
        elevation: 4,
        backgroundColor: AppPropertyColor.primary,
        child: Icon(Icons.add_rounded, color: AppPropertyColor.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SearchAndOption(searchController: searchController),
            const SizedBox(height: 10),
            TransactionFilterMenu(),
            Expanded(child: ListTransaction()),
          ],
        ),
      ),
    );
  }
}
