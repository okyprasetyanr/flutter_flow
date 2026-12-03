import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/setting/presentation/widget/list_menu/setting_content_list/setting_content_list.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class SettingListMenuMain extends StatefulWidget {
  const SettingListMenuMain({super.key});

  @override
  State<SettingListMenuMain> createState() => _SettingListMenuMainState();
}

class _SettingListMenuMainState extends State<SettingListMenuMain> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Divider(color: AppPropertyColor.greyLight, height: 1),
        Text("Preference", style: lv2TextStyleBold),
        SettingContentList(
          icon: Icons.settings_rounded,
          title: "Account",
          subtitle: "Account configuration",
          onPressed: () => (),
        ),
        SettingContentList(
          icon: Icons.security_rounded,
          title: "Security",
          subtitle: "PIN, authentication dan privacy",
          onPressed: () => (),
        ),
        SettingContentList(
          icon: Icons.notifications_active_rounded,
          title: "Notification",
          subtitle: "Reminders & Notifications",
          onPressed: () => (),
        ),
        const SizedBox(height: 10),
        const Divider(color: AppPropertyColor.greyLight, height: 1),
        Text("Data Management", style: lv2TextStyleBold),
        SettingContentList(
          icon: Icons.category_rounded,
          title: "Category",
          subtitle: "Manage Transaction Categories",
          onPressed: () => (),
          iconColor: AppPropertyColor.secondPrimary,
        ),
        const SizedBox(height: 10),
        const Divider(color: AppPropertyColor.greyLight, height: 1),
        Text("System", style: lv2TextStyleBold),
        SettingContentList(
          icon: Icons.sync_rounded,
          title: "Synchronization",
          subtitle: "Sync Status & History",
          onPressed: () => (),
          iconColor: AppPropertyColor.primary,
        ),
        const SizedBox(height: 10),
        const Divider(color: AppPropertyColor.greyLight, height: 1),
        Text("Other", style: lv2TextStyleBold),
        SettingContentList(
          icon: Icons.help_rounded,
          title: "Help & FAQ",
          onPressed: () => (),
          iconColor: AppPropertyColor.blue,
        ),
        SettingContentList(
          icon: Icons.info_rounded,
          title: "About Application",
          onPressed: () => (),
          iconColor: AppPropertyColor.blue,
        ),
      ],
    );
  }
}
