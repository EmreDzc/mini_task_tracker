import 'package:hive/hive.dart';
import '../../core/constants/enums.dart';

part 'task_model.g.dart'; // Otomatik oluşacak

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title; // Başlık (Zorunlu) [cite: 32]

  @HiveField(2)
  final String description; // Açıklama [cite: 33]

  @HiveField(3)
  final bool isCompleted; // Durum [cite: 24]

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  final TaskPriority priority; // Öncelik 

  @HiveField(6)
  final DateTime? deadline; // Bitiş tarihi (opsiyonel) [cite: 34]

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
    this.priority = TaskPriority.low,
    this.deadline,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    TaskPriority? priority,
    DateTime? deadline,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      priority: priority ?? this.priority,
      deadline: deadline ?? this.deadline,
    );
  }
}