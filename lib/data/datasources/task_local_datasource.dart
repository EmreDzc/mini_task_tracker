import 'package:hive/hive.dart';
import '../models/task_model.dart';

// Bu sınıfın görevi: Sadece Hive kutusuna veri ekleyip çıkarmak.
class TaskLocalDataSource {
  final Box<TaskModel> _taskBox;

  TaskLocalDataSource(this._taskBox);

  // Tüm görevleri getir
  List<TaskModel> getTasks() {
    return _taskBox.values.toList();
  }

  // Görev ekle veya güncelle 
  Future<void> saveTask(TaskModel task) async {
    await _taskBox.put(task.id, task);
  }

  // Görev sil
  Future<void> deleteTask(String id) async {
    await _taskBox.delete(id);
  }
  
  // Çoklu kaydetme (Senkronizasyon için lazım olacak)
  Future<void> saveAllTasks(List<TaskModel> tasks) async {
    final Map<String, TaskModel> taskMap = {for (var t in tasks) t.id: t};
    await _taskBox.putAll(taskMap);
  }
}