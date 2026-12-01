import 'package:flutter/material.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/cash_flow/cash_flow_main/cash_flow_main.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/saving_for/saving_for_main/saving_for_main.dart';
import 'package:flutter_flow/features/dashboard/presentation/widget/summary/summary_main/summary_main.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CashFlowMain(),
        const SizedBox(height: 10),
        SummaryMain(),
        const SizedBox(height: 10),
        Expanded(child: SavingForMain()),
      ],
    );
  }
}
