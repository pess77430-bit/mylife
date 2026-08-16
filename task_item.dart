class TaskItem {
  final String id;
  final String title;
  final String date;
  final String time;
  final String details;
  final bool done;

  const TaskItem({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.details,
    required this.done,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'date': date,
        'time': time,
        'details': details,
        'done': done,
      };

  factory TaskItem.fromMap(Map<String, dynamic> map) => TaskItem(
        id: map['id'] ?? '',
        title: map['title'] ?? '',
        date: map['date'] ?? '',
        time: map['time'] ?? '',
        details: map['details'] ?? '',
        done: map['done'] ?? false,
      );
}
