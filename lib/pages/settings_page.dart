import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:my_second_app/widgets/language_button.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.onThemeChanged});

  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings.title'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: Text(context.tr('settings.dark_mode')),
            value: isDark,
            onChanged: onThemeChanged,
          ),
          ListTile(
            title: Text(context.tr('settings.language')),
            trailing: const LanguageButton(),
          ),
        ],
      ),
    );
  }
}