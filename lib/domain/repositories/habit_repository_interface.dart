import '../../data/models/habit_model.dart';

abstract class IHabitRepository {
  List<HabitModel> getHabits();
  Future<void> createHabit(HabitModel habit);
  Future<void> updateHabit(HabitModel habit);
  Future<void> deleteHabit(String id);
}