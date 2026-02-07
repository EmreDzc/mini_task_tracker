import '../datasources/task_local_datasource.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';
import '../../domain/repositories/task_repository_interface.dart';

class TaskRepository implements ITaskRepository{
  final TaskLocalDataSource _localDataSource;
  final TaskRemoteDataSource _remoteDataSource;

  TaskRepository(this._localDataSource, this._remoteDataSource);

  // 1. Sadece yerel veriyi getir (Uygulama açılır açılmaz görünecek olan)
  @override
  List<TaskModel> getLocalTasks() {
    return _localDataSource.getTasks();
  }

  // 2. Remote ile senkronize etme (Arka planda çalışacak)
  @override
  Future<List<TaskModel>> syncWithRemote() async {
    try {
      // Remote'dan veriyi çek (Burada 2 sn gecikme var, simüle etmiştik)
      final remoteTasks = await _remoteDataSource.fetchTasksFromApi();

      // Gelen veriyi Local'e kaydet
      // "Server'dan gelenleri local'e ekle/güncelle".
      for (var task in remoteTasks) {
        await _localDataSource.saveTask(task);
      }

      // Güncel local listeyi dön
      return _localDataSource.getTasks();
    } catch (e) {
      // Hata olursa (internet yoksa vb.) bunu yukarı fırlat
      // UI tarafında yakalayıp "İnternet yok, güncelleyemedik" diyebiliriz.
      rethrow;
    }
  }

  // Görev Ekleme
  @override
  Future<void> createTask(TaskModel task) async {
    // Önce locale kaydet (Hız için)
    await _localDataSource.saveTask(task);
  }

  // Görev Güncelleme
  Future<void> updateTask(TaskModel task) async {
    await _localDataSource.saveTask(task);
  }

  // Görev Silme
  Future<void> deleteTask(String id) async {
    await _localDataSource.deleteTask(id);
  }
}