import '../../data/models/task_model.dart';

abstract class ITaskRepository {
  List<TaskModel> getLocalTasks();
  Future<List<TaskModel>> syncWithRemote();
  Future<void> createTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String id);
}