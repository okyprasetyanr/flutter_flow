import 'package:flutter/material.dart';

import 'package:flutter_flow/features/transaction/domain/enum/filter_menu.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class CardFilter extends StatelessWidget {
  final EnumFilterMenu filterMenu;
  const CardFilter({super.key, required this.filterMenu});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(10),
          child: Text(
            filterMenu.text,
            style: lv1TextStyleBold,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
