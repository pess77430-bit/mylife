import 'package:flutter/material.dart';

class AddEditDialog extends StatefulWidget {
  final String title;
  final List<String> fields;
  final Map<String, String> initialValues;

  const AddEditDialog({
    super.key,
    required this.title,
    required this.fields,
    this.initialValues = const {},
  });

  @override
  State<AddEditDialog> createState() => _AddEditDialogState();
}

class _AddEditDialogState extends State<AddEditDialog> {
  late final List<TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    controllers = widget.fields
        .map((f) => TextEditingController(text: widget.initialValues[f] ?? ''))
        .toList();
  }

  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        title: Text(widget.title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < widget.fields.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: controllers[i],
                    decoration: InputDecoration(
                      labelText: widget.fields[i],
                      border: const OutlineInputBorder(),
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              final out = <String, String>{};
              for (int i = 0; i < widget.fields.length; i++) {
                out[widget.fields[i]] = controllers[i].text.trim();
              }
              Navigator.pop(context, out);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
