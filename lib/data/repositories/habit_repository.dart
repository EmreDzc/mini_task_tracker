import '../datasources/habit_local_datasource.dart';
import '../models/habit_model.dart';
import '../../domain/repositories/habit_repository_interface.dart'; 

class HabitRepository implements IHabitRepository{
  final HabitLocalDataSource _localDataSource;

  HabitRepository(this._localDataSource);

  List<HabitModel> getHabits() {
    return _localDataSource.getHabits();
  }

  Future<void> createHabit(HabitModel habit) async {
    await _localDataSource.saveHabit(habit);
  }

  Future<void> updateHabit(HabitModel habit) async {
    await _localDataSource.saveHabit(habit);
  }

  Future<void> deleteHabit(String id) async {
    await _localDataSource.deleteHabit(id);
  }
}