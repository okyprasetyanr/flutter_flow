import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_flow/core/dummy/transaction_dummy.dart';
import 'package:flutter_flow/features/transaction/domain/enum/type_transaction.dart';
import 'package:flutter_flow/features/transaction/domain/model/model_transaction.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

/// Displays a monthly stacked bar chart with custom non-linear Rupiah intervals.
class DiagramChart extends StatelessWidget {
  const DiagramChart({super.key});

  // Custom non-linear Rupiah milestones from 0 up to 3,000,000
  static const List<double> _yMilestones = [
    0,
    1000,
    10000,
    30000,
    50000,
    100000,
    300000,
    500000,
    1000000,
    3000000,
  ];

  // Display labels corresponding to each milestone index
  static const List<String> _yLabels = [
    '', // Baseline (hidden so the lowest visible label starts at 1rb)
    '1rb',
    '10rb',
    '30rb',
    '50rb',
    '100rb',
    '300rb',
    '500rb',
    '1jt',
    '3jt+',
  ];

  /// Maps a raw Rupiah amount into an evenly spaced chart Y-coordinate [0.0..9.0].
  double _mapAmountToChartY(double amount) {
    if (amount <= 0) return 0.0;
    if (amount >= _yMilestones.last) {
      return (_yMilestones.length - 1).toDouble();
    }

    for (int i = 0; i < _yMilestones.length - 1; i++) {
      final double lower = _yMilestones[i];
      final double upper = _yMilestones[i + 1];

      if (amount >= lower && amount <= upper) {
        final double fraction = (amount - lower) / (upper - lower);
        return i + fraction;
      }
    }
    return 0.0;
  }

  /// Formats raw Rupiah into a readable string for tooltips (e.g. Rp 1.500.000).
  String _formatRupiah(double amount) {
    final String digits = amount.toInt().toString();
    final String formatted = digits.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return 'Rp $formatted';
  }

  @override
  Widget build(BuildContext context) {
    final dataTransaction = TransactionDummy.transaction.map(
      (e) => ModelTransaction.fromJson(data: e),
    );

    final double maxChartY = (_yMilestones.length - 1).toDouble(); // 9.0
    final int year = DateTime.now().year;
    final int month = DateTime.november;

    // Store raw Rupiah totals per day: [totalIncome, totalExpense]
    final Map<DateTime, List<double>> dailyTotals = {};

    for (final transaction in dataTransaction) {
      if (transaction.date.year == year && transaction.date.month == month) {
        final dateKey = DateTime(
          transaction.date.year,
          transaction.date.month,
          transaction.date.day,
        );

        final totals = dailyTotals.putIfAbsent(dateKey, () => [0.0, 0.0]);

        if (transaction.type == EnumTypeTransaction.income) {
          totals[0] += transaction.amount;
        } else if (transaction.type == EnumTypeTransaction.expense) {
          totals[1] += transaction.amount;
        }
      }
    }

    final int daysInMonth = DateUtils.getDaysInMonth(year, month);

    const Color incomeColor = Color(0xFF10B981);
    const Color expenseColor = Color(0xFFF43F5E);

    return SizedBox(
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BarChart(
          BarChartData(
            maxY: maxChartY,
            minY: 0.0,
            alignment: BarChartAlignment.spaceBetween,
            barTouchData: BarTouchData(
              enabled: true,
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (group) => const Color(0xFF1E293B),
                tooltipBorderRadius: BorderRadius.circular(8),
                tooltipPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  final int day = group.x;
                  final dateKey = DateTime(year, month, day);
                  final totals = dailyTotals[dateKey] ?? [0.0, 0.0];

                  const List<String> monthNames = [
                    'Jan',
                    'Feb',
                    'Mar',
                    'Apr',
                    'Mei',
                    'Jun',
                    'Jul',
                    'Agu',
                    'Sep',
                    'Okt',
                    'Nov',
                    'Des',
                  ];
                  final String formattedDate =
                      '$day ${monthNames[month - 1]} $year';

                  return BarTooltipItem(
                    '$formattedDate\n',
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    children: [
                      TextSpan(
                        text: 'In: ${_formatRupiah(totals[0])}\n',
                        style: const TextStyle(
                          color: Color(0xFF34D399),
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        ),
                      ),
                      TextSpan(
                        text: 'Out: ${_formatRupiah(totals[1])}',
                        style: const TextStyle(
                          color: Color(0xFFFB7185),
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 1.0,
              getDrawingHorizontalLine: (value) => FlLine(
                color: Colors.grey.withValues(alpha: 0.2),
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(
              show: true,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.withValues(alpha: 0.3),
                  width: 1,
                ),
                top: BorderSide(
                  color: Colors.grey.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 44,
                  interval: 1.0,
                  getTitlesWidget: (value, meta) {
                    final int index = value.toInt();
                    if (index <= 0 || index >= _yLabels.length) {
                      return const SizedBox.shrink();
                    }
                    return Text(_yLabels[index], style: lv05TextStyle);
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 28,
                  interval: 1,
                  getTitlesWidget: (value, meta) {
                    final int day = value.toInt();
                    if ([1, 7, 14, 21, daysInMonth].contains(day)) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text('$day', style: lv05TextStyleBold),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
            barGroups: List.generate(daysInMonth, (index) {
              final int day = index + 1;
              final dateKey = DateTime(year, month, day);
              final totals = dailyTotals[dateKey] ?? [0.0, 0.0];

              final double income = totals[0];
              final double expense = totals[1];

              final double mappedIncomeY = _mapAmountToChartY(income);
              final double mappedTotalY = _mapAmountToChartY(income + expense);

              return BarChartGroupData(
                x: day,
                barRods: [
                  BarChartRodData(
                    toY: mappedTotalY,
                    width: 6,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(4),
                    ),
                    rodStackItems: [
                      BarChartRodStackItem(0.0, mappedIncomeY, incomeColor),
                      BarChartRodStackItem(
                        mappedIncomeY,
                        mappedTotalY,
                        expenseColor,
                        borderSide: (income > 0 && expense > 0)
                            ? const BorderSide(color: Colors.white, width: 1)
                            : BorderSide.none,
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
