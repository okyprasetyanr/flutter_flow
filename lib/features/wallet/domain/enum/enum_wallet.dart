import 'package:flutter/material.dart';

enum EnumWallet { bca, bni, cash, dana, flip, gopay, mandiri, ovo, shopeepay }

extension EnumWalletX on EnumWallet {
  static EnumWallet fromId(String value) =>
      EnumWallet.values.firstWhere((element) => element.id == value);

  Image get icon {
    switch (this) {
      case EnumWallet.bca:
        return Image.asset("assets/bca.png");
      case EnumWallet.bni:
        return Image.asset("assets/bni.png");
      case EnumWallet.cash:
        return Image.asset("assets/cash.png");
      case EnumWallet.dana:
        return Image.asset("assets/dana.png");
      case EnumWallet.flip:
        return Image.asset("assets/flip.png");
      case EnumWallet.gopay:
        return Image.asset("assets/gopay.png");
      case EnumWallet.mandiri:
        return Image.asset("assets/mandiri.png");
      case EnumWallet.ovo:
        return Image.asset("assets/ovo.png");
      case EnumWallet.shopeepay:
        return Image.asset("assets/shopeepay.png");
    }
  }

  String get id {
    switch (this) {
      case EnumWallet.bca:
        return "wlt_001";
      case EnumWallet.bni:
        return "wlt_002";
      case EnumWallet.cash:
        return "wlt_003";
      case EnumWallet.dana:
        return "wlt_004";
      case EnumWallet.flip:
        return "wlt_005";
      case EnumWallet.gopay:
        return "wlt_006";
      case EnumWallet.mandiri:
        return "wlt_007";
      case EnumWallet.ovo:
        return "wlt_008";
      case EnumWallet.shopeepay:
        return "wlt_009";
    }
  }

  String get text {
    switch (this) {
      case EnumWallet.bca:
        return "BCA";
      case EnumWallet.bni:
        return "BNI";
      case EnumWallet.cash:
        return "Cash";
      case EnumWallet.dana:
        return "DANA";
      case EnumWallet.flip:
        return "Flip";
      case EnumWallet.gopay:
        return "GoPay";
      case EnumWallet.mandiri:
        return "Mandiri";
      case EnumWallet.ovo:
        return "OVO";
      case EnumWallet.shopeepay:
        return "ShopeePay";
    }
  }
}
