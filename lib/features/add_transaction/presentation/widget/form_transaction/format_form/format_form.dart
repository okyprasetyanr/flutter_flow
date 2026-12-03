import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class FormatForm extends StatelessWidget {
  final Image? imageIcon;
  final String text;
  final bool showArrow;
  final Icon? icon;
  const FormatForm({
    super.key,
    this.imageIcon,
    required this.text,
    this.showArrow = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: BoxBorder.all(width: 1, color: AppPropertyColor.greyLight),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            icon != null
                ? icon!
                : SizedBox(height: 40, width: 40, child: imageIcon),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: lv2TextStyle)),
            const SizedBox(width: 10),
            if (showArrow) Icon(Icons.arrow_forward_ios_rounded),
          ],
        ),
      ),
    );
  }
}
