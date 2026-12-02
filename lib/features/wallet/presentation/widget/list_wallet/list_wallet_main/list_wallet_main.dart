import 'package:flutter/material.dart';
import 'package:flutter_flow/core/dummy/wallet_dummy.dart';
import 'package:flutter_flow/features/wallet/domain/enum/enum_wallet_type.dart';
import 'package:flutter_flow/features/wallet/domain/model/model_wallet.dart';
import 'package:flutter_flow/features/wallet/presentation/widget/list_wallet/content_wallet/content_wallet.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class ListWallet extends StatelessWidget {
  const ListWallet({super.key});
  @override
  Widget build(BuildContext context) {
    EnumWalletType? type;
    bool showType = true;
    List<ModelWallet> walletList = WalletDummy.walletList
        .map((e) => ModelWallet.fromJson(data: e as Map<String, dynamic>))
        .toList();
    walletList.sort((a, b) {
      if (a.walletType == EnumWalletType.cash) return -1;
      if (b.walletType == EnumWalletType.cash) return 1;
      return a.walletType.text.compareTo(b.walletType.text);
    });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.wallet_rounded),
            const SizedBox(width: 10),
            Text("Wallet", style: subTitleTextStyle),
          ],
        ),
        // Text(
        //               "You don't have any Wallet here, create One!",
        //               style: lv2TextStyle,
        //               textAlign: TextAlign.center,
        //             );
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
            itemCount: walletList.length,
            itemBuilder: (context, index) {
              final dataWallet = walletList[index];
              if (dataWallet.walletType != type) {
                type = dataWallet.walletType;
                showType = true;
              } else {
                showType = false;
              }
              return Padding(
                padding: const EdgeInsets.only(top: 15),
                child: ContentWallet(
                  dataWallet: dataWallet,
                  showType: showType,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
