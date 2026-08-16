import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../services/notification_service.dart';
import '../services/storage_service.dart';
import '../widgets/add_edit_dialog.dart';
import '../widgets/empty_state.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  List<Lesson> lessons = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    lessons = StorageService.loadLessons();
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    await StorageService.saveLessons(lessons);
    if (mounted) setState(() {});
  }

  Future<void> _addOrEdit([Lesson? item, int? index]) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddEditDialog(
        title: item == null ? 'إضافة درس' : 'تعديل الدرس',
        fields: const ['المادة', 'المدرس', 'التاريخ', 'الوقت', 'المكان', 'ملاحظات'],
        initialValues: item == null
            ? const {}
            : {
                'المادة': item.subject,
                'المدرس': item.teacher,
                'التاريخ': item.date,
                'الوقت': item.time,
                'المكان': item.place,
                'ملاحظات': item.notes,
              },
      ),
    );
    if (result == null) return;

    final newItem = Lesson(
      id: item?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      subject: result['المادة'] ?? '',
      teacher: result['المدرس'] ?? '',
      date: result['التاريخ'] ?? '',
      time: result['الوقت'] ?? '',
      place: result['المكان'] ?? '',
      notes: result['ملاحظات'] ?? '',
    );

    if (index == null) {
      lessons.add(newItem);
    } else {
      lessons[index] = newItem;
    }
    await _save();
  }

  Future<void> _delete(int index) async {
    lessons.removeAt(index);
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = lessons.where((lesson) {
      final q = query.trim().toLowerCase();
      return lesson.subject.toLowerCase().contains(q) ||
          lesson.teacher.toLowerCase().contains(q) ||
          lesson.place.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الدروس'),
        actions: [
          IconButton(
            onPressed: () => NotificationService.showNow('تطبيق حياتي', 'تذكير بموعد درس'),
            icon: const Icon(Icons.notifications_active),
            tooltip: 'اختبار التنبيه',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addOrEdit(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'ابحث في الدروس',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    title: 'لا توجد دروس بعد',
                    subtitle: 'أضف أول درس الآن',
                    icon: Icons.book,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final lesson = filtered[i];
                      final realIndex = lessons.indexWhere((e) => e.id == lesson.id);
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.book),
                          title: Text(lesson.subject),
                          subtitle: Text(
                            '${lesson.teacher}\n${lesson.date} - ${lesson.time}\n${lesson.place}\n${lesson.notes}',
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') _addOrEdit(lesson, realIndex);
                              if (value == 'delete') _delete(realIndex);
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'edit', child: Text('تعديل')),
                              PopupMenuItem(value: 'delete', child: Text('حذف')),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
