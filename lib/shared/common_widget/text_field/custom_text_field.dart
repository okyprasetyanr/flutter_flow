// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class CustomTextField extends StatelessWidget {
  final bool expand;
  final FocusNode? focusNode;
  final Widget? prefix;
  final String? label;
  final bool hintVisibility;
  final bool password;
  final TextEditingController? controller;
  final bool? enable;
  final bool moreRadius;
  final TextInputType? inputType;
  final BuildContext? context;
  final FormFieldValidator<String>? validator;
  final bool alignEnd;
  final List<TextInputFormatter>? inputFormatter;
  final Function(String value)? onChanged;
  final Function(bool value)? changeVisiblePass;
  final bool visiblepass;
  final bool labelVisibility;
  final int maxLine;
  const CustomTextField({
    super.key,
    this.maxLine = 1,
    this.focusNode,
    this.prefix,
    this.label,
    this.hintVisibility = true,
    this.labelVisibility = true,
    this.password = false,
    this.controller,
    this.enable,
    this.moreRadius = false,
    this.inputType,
    this.context,
    this.validator,
    this.alignEnd = false,
    this.inputFormatter,
    this.onChanged,
    this.changeVisiblePass,
    this.visiblepass = false,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      textAlignVertical: expand
          ? TextAlignVertical.top
          : TextAlignVertical.center,
      maxLines: expand ? null : maxLine,
      expands: expand,
      focusNode: focusNode,
      textAlign: alignEnd ? TextAlign.end : TextAlign.start,
      validator: validator,
      keyboardType: inputType ?? TextInputType.text,
      enabled: enable,
      controller: controller,
      style: lv1TextStyle,
      obscureText: password ? !visiblepass : false,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppPropertyColor.primary, width: 2),
        ),
        suffixIcon: password
            ? IconButton(
                icon: Icon(
                  visiblepass ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  changeVisiblePass!(!visiblepass);
                },
              )
            : null,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        label: labelVisibility ? Text(label!, style: lv2TextStyle) : null,
        hint: hintVisibility
            ? Text("${label ?? ""}...", style: lv1TextStyle)
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(moreRadius ? 13 : 6),
        ),
        errorStyle: lv05TextStyleRed,
        prefixIcon: prefix,
      ),
      onChanged: (value) {
        onChanged != null ? onChanged!(value) : null;
      },
    );
  }
}
