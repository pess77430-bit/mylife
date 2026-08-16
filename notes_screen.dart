import 'package:flutter/material.dart';
import '../models/note_item.dart';
import '../services/storage_service.dart';
import '../widgets/add_edit_dialog.dart';
import '../widgets/empty_state.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<NoteItem> notes = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    notes = StorageService.loadNotes();
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    await StorageService.saveNotes(notes);
    if (mounted) setState(() {});
  }

  Future<void> _addOrEdit([NoteItem? item, int? index]) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddEditDialog(
        title: item == null ? 'إضافة ملاحظة' : 'تعديل الملاحظة',
        fields: const ['العنوان', 'المحتوى', 'المادة', 'التاريخ'],
        initialValues: item == null
            ? const {}
            : {
                'العنوان': item.title,
                'المحتوى': item.content,
                'المادة': item.subject,
                'التاريخ': item.date,
              },
      ),
    );
    if (result == null) return;

    final newItem = NoteItem(
      id: item?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: result['العنوان'] ?? '',
      content: result['المحتوى'] ?? '',
      subject: result['المادة'] ?? '',
      date: result['التاريخ'] ?? '',
    );

    if (index == null) {
      notes.add(newItem);
    } else {
      notes[index] = newItem;
    }
    await _save();
  }

  Future<void> _delete(int index) async {
    notes.removeAt(index);
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = notes.where((note) {
      final q = query.trim().toLowerCase();
      return note.title.toLowerCase().contains(q) ||
          note.content.toLowerCase().contains(q) ||
          note.subject.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('الملاحظات')),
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
                hintText: 'ابحث في الملاحظات',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(
                    title: 'لا توجد ملاحظات بعد',
                    subtitle: 'أضف أول ملاحظة الآن',
                    icon: Icons.note,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final note = filtered[i];
                      final realIndex = notes.indexWhere((e) => e.id == note.id);
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.note),
                          title: Text(note.title),
                          subtitle: Text('${note.subject}\n${note.date}\n${note.content}'),
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') _addOrEdit(note, realIndex);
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
