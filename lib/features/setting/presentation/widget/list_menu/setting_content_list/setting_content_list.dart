import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/shared/widget/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SettingContentList extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onPressed;
  const SettingContentList({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
    this.iconColor,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 10, top: 10, bottom: 10),
      child: AnimationBounce(
        onTap: onPressed,
        pop: false,
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? AppPropertyColor.black),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: lv2TextStyle),
                  if (subtitle != null) Text(subtitle!, style: lv1TextStyle),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Icon(Icons.arrow_forward_ios_rounded),
          ],
        ),
      ),
    );
  }
}
