import 'package:flutter/material.dart';
import 'lessons_screen.dart';
import 'tasks_screen.dart';
import 'notes_screen.dart';
import 'calendar_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  final screens = const [
    LessonsScreen(),
    TasksScreen(),
    NotesScreen(),
    CalendarScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: screens[index],
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (v) => setState(() => index = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.book), label: 'الدروس'),
            NavigationDestination(icon: Icon(Icons.check_circle), label: 'المهام'),
            NavigationDestination(icon: Icon(Icons.note), label: 'الملاحظات'),
            NavigationDestination(icon: Icon(Icons.calendar_month), label: 'التقويم'),
            NavigationDestination(icon: Icon(Icons.settings), label: 'الإعدادات'),
          ],
        ),
      ),
    );
  }
}
