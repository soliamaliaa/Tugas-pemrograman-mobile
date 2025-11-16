// model/activity_model.dart
class Activity {
  String name;
  String category;
  int duration; // jam, 1-8
  bool isDone;
  String? note;

  Activity({
    required this.name,
    required this.category,
    required this.duration,
    required this.isDone,
    this.note,
  });

  // Untuk kebutuhan penyimpanan/serialisasi (opsional)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'duration': duration,
      'isDone': isDone,
      'note': note,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      name: map['name'] ?? '',
      category: map['category'] ?? 'Lainnya',
      duration: (map['duration'] ?? 1) as int,
      isDone: map['isDone'] ?? false,
      note: map['note'],
    );
  }
}
