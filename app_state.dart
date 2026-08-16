import 'package:flutter/material.dart';
import 'storage_service.dart';

class AppState extends ChangeNotifier {
  ThemeMode themeMode = StorageService.loadThemeMode();
  String languageCode = StorageService.loadLanguage();

  Future<void> toggleTheme() async {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await StorageService.saveThemeMode(themeMode);
    notifyListeners();
  }

  Future<void> setLanguage(String code) async {
    languageCode = code;
    await StorageService.saveLanguage(code);
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required Widget child,
  }) : super(notifier: notifier, child: child);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
}
