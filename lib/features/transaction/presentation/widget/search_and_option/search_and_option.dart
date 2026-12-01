import 'package:flutter/material.dart';
import 'package:flutter_flow/features/shared/widget/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/shared/common_widget/text_field/custom_text_field.dart';

class SearchAndOption extends StatelessWidget {
  final TextEditingController searchController;
  const SearchAndOption({super.key, required this.searchController});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextField(
            controller: searchController,
            label: "Search",
            labelVisibility: false,
            moreRadius: true,
            prefix: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(width: 20),
        AnimationBounce(
          onTap: () => (),
          child: Icon(Icons.filter_list_alt, size: 30),
        ),
      ],
    );
  }
}
