import 'package:hive/hive.dart';
import '../models/habit_model.dart';

class HabitLocalDataSource {
  final Box<HabitModel> _habitBox;

  HabitLocalDataSource(this._habitBox);

  List<HabitModel> getHabits() {
    return _habitBox.values.toList();
  }

  Future<void> saveHabit(HabitModel habit) async {
    await _habitBox.put(habit.id, habit);
  }

  Future<void> deleteHabit(String id) async {
    await _habitBox.delete(id);
  }
}