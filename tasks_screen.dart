import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../services/storage_service.dart';
import '../widgets/add_edit_dialog.dart';
import '../widgets/empty_state.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<TaskItem> tasks = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    tasks = StorageService.loadTasks();
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    await StorageService.saveTasks(tasks);
    if (mounted) setState(() {});
  }

  Future<void> _addOrEdit([TaskItem? item, int? index]) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddEditDialog(
        title: item == null ? 'إضافة مهمة' : 'تعديل المهمة',
        fields: const ['العنوان', 'التاريخ', 'الوقت', 'التفاصيل'],
        initialValues: item == null
            ? const {}
            : {
                'العنوان': item.title,
                'التاريخ': item.date,
                'الوقت': item.time,
                'التفاصيل': item.details,
              },
      ),
    );
    if (result == null) return;

    final newItem = TaskItem(
      id: item?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: result['العنوان'] ?? '',
      date: result['التاريخ'] ?? '',
      time: result['الوقت'] ?? '',
      details: result['التفاصيل'] ?? '',
      done: item?.done ?? false,
    );

    if (index == null) {
      tasks.add(newItem);
    } else {
      tasks[index] = newItem;
    }
    await _save();
  }

  Future<void> _toggle(int index, bool value) async {
    final task = tasks[index];
    tasks[index] = TaskItem(
      id: task.id,
      title: task.title,
      date: task.date,
      time: task.time,
      details: task.details,
      done: value,
    );
    await _save();
  }

  Future<void> _delete(int index) async {
    tasks.removeAt(index);
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = tasks.where((task) {
      final q = query.trim().toLowerCase();
      return task.title.toLowerCase().contains(q) ||
          task.details.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('المهام')),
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
                hintText: 'ابحث في المهام',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    title: 'لا توجد مهام بعد',
                    subtitle: 'أضف أول مهمة الآن',
                    icon: Icons.check_circle,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final task = filtered[i];
                      final realIndex = tasks.indexWhere((e) => e.id == task.id);
                      return Card(
                        child: CheckboxListTile(
                          value: task.done,
                          onChanged: (v) => _toggle(realIndex, v ?? false),
                          title: Text(task.title),
                          subtitle: Text('${task.date} - ${task.time}\n${task.details}'),
                          secondary: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') _addOrEdit(task, realIndex);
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
