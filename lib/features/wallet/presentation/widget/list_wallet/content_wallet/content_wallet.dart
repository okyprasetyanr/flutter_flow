import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/shared/widget/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/features/wallet/domain/enum/enum_wallet.dart';
import 'package:flutter_flow/features/wallet/domain/enum/enum_wallet_type.dart';
import 'package:flutter_flow/features/wallet/domain/model/model_wallet.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class ContentWallet extends StatelessWidget {
  final ModelWallet dataWallet;
  final bool showType;
  const ContentWallet({
    super.key,
    required this.dataWallet,
    required this.showType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showType) ...[
          Text(dataWallet.walletType.text, style: lv2TextStyleBold),
          const Divider(color: AppPropertyColor.greyLight, height: 1),
          const SizedBox(height: 10),
        ],
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: [
              SizedBox(
                height: 40,
                width: 40,
                child: EnumWalletX.fromId(dataWallet.walletId).icon,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      EnumWalletX.fromId(dataWallet.walletId).text,
                      style: lv2TextStyleLightBold,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatPriceRp(dataWallet.walletAmount),
                      style: lv2TextStyleLightBoldPrimary,
                    ),
                  ],
                ),
              ),
              AnimationBounce(
                onTap: () => (),
                child: Icon(Icons.more_vert_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
