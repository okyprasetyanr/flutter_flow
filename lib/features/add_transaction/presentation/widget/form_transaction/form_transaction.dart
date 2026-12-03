import 'package:flutter/material.dart';
import 'package:flutter_flow/features/add_transaction/presentation/widget/form_transaction/format_form/format_form.dart';
import 'package:flutter_flow/features/shared/enum/icon_from_id.dart';
import 'package:flutter_flow/features/shared/widget/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/features/wallet/domain/enum/enum_wallet.dart';
import 'package:flutter_flow/shared/common_widget/text_field/custom_text_field.dart';
import 'package:flutter_flow/shared/helper/helper_date/helper_date_convert/helper_date_convert.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class FormTransaction extends StatelessWidget {
  final TextEditingController noteController;
  const FormTransaction({super.key, required this.noteController});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: Text("Category", style: lv2TextStyleBold),
        ),
        AnimationBounce(
          pop: false,
          onTap: () => (),
          child: FormatForm(
            imageIcon: EnumCategory.other.icon,
            text: "Select Category",
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: Text("Wallet", style: lv2TextStyleBold),
        ),
        AnimationBounce(
          pop: false,
          onTap: () => (),
          child: FormatForm(
            imageIcon: EnumWallet.cash.icon,
            text: "Select Wallet",
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: Text("Date", style: lv2TextStyleLightBold),
        ),
        AnimationBounce(
          pop: false,
          onTap: () => (),
          child: FormatForm(
            icon: Icon(Icons.calendar_month_outlined, size: 40),
            text: HelperDateConvert.toDisplayUI(date: DateTime.now()),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: Text("Note (Optional)", style: lv2TextStyleLightBold),
        ),
        SizedBox(
          height: 110,
          child: CustomTextField(
            expand: true,
            controller: noteController,
            hintVisibility: true,
            label: "Example: Bought Lunch",
            labelVisibility: false,
          ),
        ),
      ],
    );
  }
}
