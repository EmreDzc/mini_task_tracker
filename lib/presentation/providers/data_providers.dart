import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../data/datasources/task_local_datasource.dart';
import '../../data/datasources/task_remote_datasource.dart';
import '../../data/models/task_model.dart';
import '../../data/models/habit_model.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/datasources/habit_local_datasource.dart';
import '../../data/repositories/habit_repository.dart';
import '../../domain/repositories/task_repository_interface.dart';
import '../../domain/repositories/habit_repository_interface.dart';

// --- HIVE KUTULARI ---
// Bu provider'lar main.dart'ta açtığımız kutuları UI'a taşır.

final taskBoxProvider = Provider<Box<TaskModel>>((ref) {
  return Hive.box<TaskModel>('tasks');
});

final habitBoxProvider = Provider<Box<HabitModel>>((ref) {
  return Hive.box<HabitModel>('habits');
});

// --- DATASOURCES ---

final taskLocalDataSourceProvider = Provider<TaskLocalDataSource>((ref) {
  final box = ref.watch(taskBoxProvider);
  return TaskLocalDataSource(box);
});

final taskRemoteDataSourceProvider = Provider<TaskRemoteDataSource>((ref) {
  return TaskRemoteDataSource();
});

// --- REPOSITORIES ---

final taskRepositoryProvider = Provider<ITaskRepository>((ref) {
  final local = ref.watch(taskLocalDataSourceProvider);
  final remote = ref.watch(taskRemoteDataSourceProvider);
  return TaskRepository(local, remote);
});

// --- HABIT PROVIDERS ---

final habitLocalDataSourceProvider = Provider<HabitLocalDataSource>((ref) {
  final box = ref.watch(habitBoxProvider);
  return HabitLocalDataSource(box);
});

final habitRepositoryProvider = Provider<IHabitRepository>((ref) {
  final local = ref.watch(habitLocalDataSourceProvider);
  return HabitRepository(local);
});