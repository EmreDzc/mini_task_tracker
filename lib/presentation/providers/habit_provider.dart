import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart'; // ID üretmek için
import '../../data/models/habit_model.dart';
import 'data_providers.dart';

class HabitNotifier extends AsyncNotifier<List<HabitModel>> {
  
  @override
  Future<List<HabitModel>> build() async {
    final repository = ref.read(habitRepositoryProvider);
    return repository.getHabits();
  }

  // Alışkanlık Ekle
  Future<void> addHabit(String title, int targetDays) async {
    final repository = ref.read(habitRepositoryProvider);
    final uuid = const Uuid().v4();

    final newHabit = HabitModel(
      id: uuid,
      title: title,
      targetDays: targetDays,
      createdAt: DateTime.now(),
      completedDates: [],
    );

    await repository.createHabit(newHabit);
    
    // Listeyi güncelle
    final currentList = state.value ?? [];
    state = AsyncData([...currentList, newHabit]);
  }

  // Bugün yapıldı olarak işaretle / geri al
  Future<void> toggleToday(HabitModel habit) async {
    final repository = ref.read(habitRepositoryProvider);
    final now = DateTime.now();
    
    // Bugünün tarihini temiz bir şekilde alma
    final today = DateTime(now.year, now.month, now.day);

    List<DateTime> newDates = List.from(habit.completedDates);

    // Listede bugün var mı kontrol et
    final isDoneToday = newDates.any((d) => 
      d.year == today.year && d.month == today.month && d.day == today.day
    );

    if (isDoneToday) {
      // Varsa çıkar (Undo)
      newDates.removeWhere((d) => 
        d.year == today.year && d.month == today.month && d.day == today.day
      );
    } else {
      // Yoksa ekle (Done)
      newDates.add(today);
    }

    // Yeni modeli oluştur
    final updatedHabit = habit.copyWith(completedDates: newDates);

    // Kaydet
    await repository.updateHabit(updatedHabit);

    // State güncelle
    final currentList = state.value ?? [];
    final newList = currentList.map((h) => h.id == habit.id ? updatedHabit : h).toList();
    state = AsyncData(newList);
  }

  // Silme
  Future<void> deleteHabit(String id) async {
    final repository = ref.read(habitRepositoryProvider);
    await repository.deleteHabit(id);

    final currentList = state.value ?? [];
    final newList = currentList.where((h) => h.id != id).toList();
    state = AsyncData(newList);
  }
}

// UI Provider
final habitListProvider = AsyncNotifierProvider<HabitNotifier, List<HabitModel>>(() {
  return HabitNotifier();
});