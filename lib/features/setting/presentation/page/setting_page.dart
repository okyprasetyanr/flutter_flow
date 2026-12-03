import 'package:flutter/material.dart';
import 'package:flutter_flow/features/setting/presentation/widget/list_menu/setting_list_menu%20main/setting_list_menu_main.dart';
import 'package:flutter_flow/features/setting/presentation/widget/logout/setting_logout.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: SettingListMenuMain()),
        SettingLogout(),
      ],
    );
  }
}
