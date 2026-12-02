import 'package:flutter_flow/features/wallet/domain/enum/enum_model_wallet.dart';
import 'package:flutter_flow/features/wallet/domain/enum/enum_wallet_type.dart';

class ModelWallet {
  final String walletId;
  final EnumWalletType walletType;
  final double walletAmount;

  ModelWallet({
    required this.walletType,
    required this.walletId,
    required this.walletAmount,
  });

  factory ModelWallet.fromJson({required Map<String, dynamic> data}) {
    return ModelWallet(
      walletType: EnumWalletTypeX.fromString(
        data[EnumModelWallet.walletType.value],
      ),
      walletId: data[EnumModelWallet.walletId.value],
      walletAmount: data[EnumModelWallet.walletAmount.value],
    );
  }
}
