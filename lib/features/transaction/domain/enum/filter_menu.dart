enum EnumFilterMenu { all, income, expense }

extension FilterMenuX on EnumFilterMenu {
  static EnumFilterMenu fromSelected(String value) =>
      EnumFilterMenu.values.firstWhere(
        (element) => element.text == value,
        orElse: () => EnumFilterMenu.all,
      );

  String get text {
    switch (this) {
      case EnumFilterMenu.all:
        return "All";
      case EnumFilterMenu.income:
        return "Income";
      case EnumFilterMenu.expense:
        return "Expense";
    }
  }
}
