import 'package:flutter/material.dart';
import 'app.dart';
import 'screens/splash_screen.dart';
import 'services/app_state.dart';
import 'services/notification_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  await NotificationService.init();
  runApp(AppStateScope(notifier: AppState(), child: const MyLifeApp()));
}
