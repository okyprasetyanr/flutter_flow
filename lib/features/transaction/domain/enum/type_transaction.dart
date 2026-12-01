enum EnumTypeTransaction { income, expense }

extension EnumTypeTransactionX on EnumTypeTransaction {
  static EnumTypeTransaction fromString(String value) =>
      EnumTypeTransaction.values.firstWhere((element) => element.name == value);

  String get text {
    switch (this) {
      case EnumTypeTransaction.income:
        return "Income";
      case EnumTypeTransaction.expense:
        return "Expense";
    }
  }
}
