class Lesson {
  final String id;
  final String subject;
  final String teacher;
  final String date;
  final String time;
  final String place;
  final String notes;

  const Lesson({
    required this.id,
    required this.subject,
    required this.teacher,
    required this.date,
    required this.time,
    required this.place,
    required this.notes,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'subject': subject,
        'teacher': teacher,
        'date': date,
        'time': time,
        'place': place,
        'notes': notes,
      };

  factory Lesson.fromMap(Map<String, dynamic> map) => Lesson(
        id: map['id'] ?? '',
        subject: map['subject'] ?? '',
        teacher: map['teacher'] ?? '',
        date: map['date'] ?? '',
        time: map['time'] ?? '',
        place: map['place'] ?? '',
        notes: map['notes'] ?? '',
      );
}
