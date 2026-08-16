class NoteItem {
  final String id;
  final String title;
  final String content;
  final String subject;
  final String date;

  const NoteItem({
    required this.id,
    required this.title,
    required this.content,
    required this.subject,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'content': content,
        'subject': subject,
        'date': date,
      };

  factory NoteItem.fromMap(Map<String, dynamic> map) => NoteItem(
        id: map['id'] ?? '',
        title: map['title'] ?? '',
        content: map['content'] ?? '',
        subject: map['subject'] ?? '',
        date: map['date'] ?? '',
      );
}
