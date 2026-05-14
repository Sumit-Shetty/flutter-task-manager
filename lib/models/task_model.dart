import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String status; // "pending" or "completed"
  final String userId;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.userId,
  });

  /// Factory constructor to create a Task from a Firestore document map.
  factory Task.fromMap(Map<String, dynamic> map, String id) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
      status: map['status'] ?? 'pending',
      userId: map['userId'] ?? '',
    );
  }

  /// Serializes the Task to a map suitable for Firestore.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'status': status,
      'userId': userId,
    };
  }

  /// Creates a copy of this Task with the given fields replaced.
  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    String? status,
    String? userId,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      status: status ?? this.status,
      userId: userId ?? this.userId,
    );
  }
}
