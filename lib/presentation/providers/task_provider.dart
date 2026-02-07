import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/enums.dart';
import '../../data/models/task_model.dart';
import 'data_providers.dart'; 
import 'package:flutter/foundation.dart';

// --- FILTER ENUM ---
enum TaskFilter { all, active, done }

// --- FILTER PROVIDER (Notifier Kullanımı) ---
// Filtreleme durumunu yöneten sınıf
class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() {
    return TaskFilter.all; 
  }

  void setFilter(TaskFilter filter) {
    state = filter;
  }
}

// UI'ın kullanacağı provider
final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(() {
  return TaskFilterNotifier();
});


// --- SEARCH PROVIDER (Notifier Kullanımı) ---
// Arama metnini yöneten sınıf
class TaskSearchNotifier extends Notifier<String> {
  @override
  String build() {
    return ''; 
  }

  void setSearch(String query) {
    state = query;
  }
}

// UI'ın kullanacağı provider
final taskSearchProvider = NotifierProvider<TaskSearchNotifier, String>(() {
  return TaskSearchNotifier();
});

// --- TASK NOTIFIER ---
class TaskNotifier extends AsyncNotifier<List<TaskModel>> {
  
  // 1. Başlangıç (Build)
  @override
  Future<List<TaskModel>> build() async {
    final repository = ref.read(taskRepositoryProvider);
    
    // Strateji: Önce Local veriyi hemen göster, kullanıcı beklemesin.
    final localTasks = repository.getLocalTasks();
    
    // Arka planda Remote ile senkronize et (Async işlem)
    Future.microtask(() async {
      try {
        final remoteTasks = await repository.syncWithRemote();
        // Eğer yeni veri gelirse state'i güncelle
        state = AsyncData(remoteTasks);
      } catch (e) {
        // Hata olursa (internet yoksa) mevcut local veride kal, ama hatayı logla
        debugPrint("Sync hatası: $e"); 
      }
    });

    return localTasks;
  }

  // Görev Ekleme
  Future<void> addTask(String title, String description, TaskPriority priority, DateTime? deadline) async {
    final repository = ref.read(taskRepositoryProvider);
    
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // Basit ID
      title: title,
      description: description,
      createdAt: DateTime.now(),
      priority: priority,
      deadline: deadline,
      isCompleted: false,
    );

    // 1. Repository'ye kaydet
    await repository.createTask(newTask);

    // 2. State'i güncelle (Listeye yenisini ekle)
    // Önceki liste varsa al, yoksa boş liste
    final currentList = state.value ?? [];
    state = AsyncData([...currentList, newTask]);
  }

  // Görev Tamamlama / Geri Alma
  Future<void> toggleStatus(TaskModel task) async {
    final repository = ref.read(taskRepositoryProvider);
    
    // Kopyasını oluştur ve durumu tersine çevir
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

    await repository.updateTask(updatedTask);

    // Listeyi güncelle
    final currentList = state.value ?? [];
    final newList = currentList.map((t) => t.id == task.id ? updatedTask : t).toList();
    state = AsyncData(newList);
  }

  // Görev Silme
  Future<void> deleteTask(String taskId) async {
    final repository = ref.read(taskRepositoryProvider);
    await repository.deleteTask(taskId);

    final currentList = state.value ?? [];
    // ID'si eşleşmeyeni tut (eşleşeni at)
    final newList = currentList.where((t) => t.id != taskId).toList();
    state = AsyncData(newList);
  }
}

// --- MAIN PROVIDER ---
// UI'ın kullanacağı ana provider
final taskListProvider = AsyncNotifierProvider<TaskNotifier, List<TaskModel>>(() {
  return TaskNotifier();
});


// --- FILTERED LIST PROVIDER ---
// UI Sadece bunu dinleyecek! 
// Hem Arama hem de Filtreleme mantığını burada birleştiriyoruz.
final filteredTaskListProvider = Provider<AsyncValue<List<TaskModel>>>((ref) {
  final tasksState = ref.watch(taskListProvider);
  final filter = ref.watch(taskFilterProvider);
  final searchQuery = ref.watch(taskSearchProvider).toLowerCase();

  return tasksState.whenData((tasks) {
    return tasks.where((task) {
      bool matchesFilter = false;
      if (filter == TaskFilter.all) {
        matchesFilter = true;
      } else if (filter == TaskFilter.active) {
        matchesFilter = !task.isCompleted;
      } else if (filter == TaskFilter.done) {
        matchesFilter = task.isCompleted;
      }

      // 2. Arama Kontrolü
      final matchesSearch = task.title.toLowerCase().contains(searchQuery);

      return matchesFilter && matchesSearch;
    }).toList();
  });
});