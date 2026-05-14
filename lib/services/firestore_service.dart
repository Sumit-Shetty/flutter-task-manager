import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirestoreService {
  final CollectionReference _tasksCollection =
      FirebaseFirestore.instance.collection('tasks');

  /// Returns a real-time stream of all tasks for [userId], ordered by date descending.
  Stream<List<Task>> getTasks(String userId) {
    return _tasksCollection
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final tasks = snapshot.docs.map((doc) {
        return Task.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
      // Sort in-memory by date descending (avoids Firestore composite index requirement)
      tasks.sort((a, b) => b.date.compareTo(a.date));
      return tasks;
    });
  }

  /// Adds a new task document to Firestore.
  Future<void> addTask(Task task) async {
    try {
      await _tasksCollection.add(task.toMap());
    } catch (e) {
      throw Exception('Unable to add task. Please check your connection and try again.');
    }
  }

  /// Updates an existing task by its [task.id].
  Future<void> updateTask(Task task) async {
    try {
      await _tasksCollection.doc(task.id).update(task.toMap());
    } catch (e) {
      throw Exception('Unable to update task. Please try again.');
    }
  }

  /// Deletes a task by its [taskId].
  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksCollection.doc(taskId).delete();
    } catch (e) {
      throw Exception('Unable to delete task. Please try again.');
    }
  }

  /// Toggles the status of a task between "pending" and "completed".
  Future<void> toggleTaskStatus(String taskId, String currentStatus) async {
    try {
      final newStatus =
          currentStatus == 'pending' ? 'completed' : 'pending';
      await _tasksCollection.doc(taskId).update({'status': newStatus});
    } catch (e) {
      throw Exception('Unable to update task status. Please try again.');
    }
  }
}
