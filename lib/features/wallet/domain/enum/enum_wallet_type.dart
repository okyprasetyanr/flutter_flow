enum EnumWalletType { ewallet, bank, cash }

extension EnumWalletTypeX on EnumWalletType {
  static EnumWalletType fromString(String value) =>
      EnumWalletType.values.firstWhere((element) => element.name == value);
  String get text {
    switch (this) {
      case EnumWalletType.ewallet:
        return "E-Wallet";
      case EnumWalletType.bank:
        return "Bank";
      case EnumWalletType.cash:
        return "Cash";
    }
  }
}
