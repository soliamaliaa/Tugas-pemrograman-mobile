class Note {
  String title;
  String content;
  String category;
  DateTime date;

  Note({
    required this.title,
    required this.content,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      category: map['category'] ?? 'Lain-lain',
      date: DateTime.parse(map['date']),
    );
  }
}
