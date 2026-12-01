import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/cash_flow/cash_flow_income_expense/cash_flow_income_expense.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/cash_flow/cash_flow_balance/cash_flow_balance.dart';

class CashFlowMain extends StatelessWidget {
  const CashFlowMain({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CashFlowBalance(),
        const SizedBox(height: 10),
        CashFlowIncomeExpense(),
      ],
    );
  }
}
