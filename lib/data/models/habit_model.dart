import 'package:hive/hive.dart';

part 'habit_model.g.dart'; 

@HiveType(typeId: 2)
class HabitModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title; 

  @HiveField(2)
  final int targetDays; 

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final List<DateTime> completedDates; 

  HabitModel({
    required this.id,
    required this.title,
    required this.targetDays,
    required this.createdAt,
    this.completedDates = const [],
  });

  
  int get currentStreak {
    if (completedDates.isEmpty) return 0;
    
    final sortedDates = List<DateTime>.from(completedDates);
    sortedDates.sort((a, b) => b.compareTo(a)); 

    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));

    final lastCompletion = sortedDates.first;
    bool isToday = lastCompletion.year == today.year && lastCompletion.month == today.month && lastCompletion.day == today.day;
    bool isYesterday = lastCompletion.year == yesterday.year && lastCompletion.month == yesterday.month && lastCompletion.day == yesterday.day;

    if (!isToday && !isYesterday) {
      return 0;
    }

    return completedDates.length; 
  }

  bool get isCompletedToday {
    if (completedDates.isEmpty) return false;
    final now = DateTime.now();
    final last = completedDates.last; 
    return last.year == now.year && last.month == now.month && last.day == now.day;
  }

  HabitModel copyWith({
    String? id,
    String? title,
    int? targetDays,
    DateTime? createdAt,
    List<DateTime>? completedDates,
  }) {
    return HabitModel(
      id: id ?? this.id,
      title: title ?? this.title,
      targetDays: targetDays ?? this.targetDays,
      createdAt: createdAt ?? this.createdAt,
      completedDates: completedDates ?? this.completedDates,
    );
  }
}