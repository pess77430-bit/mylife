import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = StorageService.loadLessons();
    final tasks = StorageService.loadTasks();
    final notes = StorageService.loadNotes();

    return Scaffold(
      appBar: AppBar(title: const Text('التقويم')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'العناصر القادمة',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...lessons.map(
            (e) => Card(
              child: ListTile(
                leading: const Icon(Icons.book),
                title: Text('درس: ${e.subject}'),
                subtitle: Text('${e.date} - ${e.time}'),
              ),
            ),
          ),
          ...tasks.map(
            (e) => Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle),
                title: Text('مهمة: ${e.title}'),
                subtitle: Text('${e.date} - ${e.time}'),
              ),
            ),
          ),
          ...notes.map(
            (e) => Card(
              child: ListTile(
                leading: const Icon(Icons.note),
                title: Text('ملاحظة: ${e.title}'),
                subtitle: Text(e.date),
              ),
            ),
          ),
          if (lessons.isEmpty && tasks.isEmpty && notes.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('لا توجد عناصر لعرضها بعد.')),
            ),
        ],
      ),
    );
  }
}
