import 'package:flutter/material.dart';
import '../services/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('الوضع الليلي'),
            value: state.themeMode == ThemeMode.dark,
            onChanged: (_) => state.toggleTheme(),
          ),
          ListTile(
            title: const Text('اللغة'),
            subtitle: Text(state.languageCode == 'ar' ? 'العربية' : 'English'),
            trailing: DropdownButton<String>(
              value: state.languageCode,
              items: const [
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (value) {
                if (value != null) state.setLanguage(value);
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'هذا التطبيق يحفظ بياناتك محليًا فقط على الجهاز.',
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
