import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/enums.dart';
import '../../core/constants/quotes.dart';
import '../providers/task_provider.dart';
import '../widgets/task_item.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(filteredTaskListProvider);
    final currentFilter = ref.watch(taskFilterProvider);

    // RENK AYARINI BURADA YAPIYORUZ (Tutarlılık İçin)
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // İstediğin "Soluk Siyah" ve "Soluk Beyaz" tonları:
    final emptyIconColor = isDark ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.4);
    final emptyTitleColor = isDark ? Colors.grey.shade300 : Colors.grey.shade800;
    final emptyTextColor = isDark ? Colors.grey.shade500 : Colors.grey.shade600;

    return Column(
      children: [
        // --- Arama ve Filtre ---
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              TextField(
                onChanged: (value) {
                  ref.read(taskSearchProvider.notifier).setSearch(value);
                },
                style: const TextStyle(color: Colors.black), 
                decoration: InputDecoration(
                  labelText: 'Search Tasks',
                  labelStyle: TextStyle(color: Colors.grey.shade800),
                  prefixIcon: Icon(Icons.search, color: Colors.grey.shade800),
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9), 
                ),
              ),
              const SizedBox(height: 12),
              
              SegmentedButton<TaskFilter>(
                segments: const [
                  ButtonSegment(
                    value: TaskFilter.all, 
                    label: Text('All', style: TextStyle(color: Colors.black)), 
                    icon: Icon(Icons.list, color: Colors.black),
                  ),
                  ButtonSegment(
                    value: TaskFilter.active, 
                    label: Text('Active', style: TextStyle(color: Colors.black)), 
                    icon: Icon(Icons.circle_outlined, color: Colors.black),
                  ),
                  ButtonSegment(
                    value: TaskFilter.done, 
                    label: Text('Done', style: TextStyle(color: Colors.black)), 
                    icon: Icon(Icons.check_circle, color: Colors.black),
                  ),
                ],
                selected: {currentFilter},
                onSelectionChanged: (newSelection) {
                  ref.read(taskFilterProvider.notifier).setFilter(newSelection.first);
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.deepPurple.shade100; 
                    }
                    return Colors.white.withOpacity(0.8); 
                  }),
                  foregroundColor: WidgetStateProperty.all(Colors.black),
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 10),

        // --- Liste ---
        Expanded(
          child: tasksAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
            data: (tasks) {
              // --- BOŞ DURUM (BURASI GÜNCELLENDİ) ---
              if (tasks.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ROKET İKONU
                        Icon(Icons.rocket_launch, size: 80, color: emptyIconColor),
                        const SizedBox(height: 24),
                        
                        // BAŞLIK
                        Text(
                          "Awesome! No tasks left.",
                          style: TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold, 
                            color: emptyTitleColor, // Ayarladığımız renk
                          ),
                        ),
                        const SizedBox(height: 12),
                        
                        // MOTİVASYON SÖZÜ
                        Text(
                          "\"${AppQuotes.getRandomQuote()}\"",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14, 
                            fontStyle: FontStyle.italic, 
                            color: emptyTextColor, // Ayarladığımız renk
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskItem(
                    task: task,
                    onToggle: () {
                      ref.read(taskListProvider.notifier).toggleStatus(task);
                    },
                    onDelete: () {
                      ref.read(taskListProvider.notifier).deleteTask(task.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${task.title} deleted"),
                          action: SnackBarAction(
                            label: "Undo",
                            onPressed: () {
                              ref.read(taskListProvider.notifier).addTask(
                                task.title, task.description, task.priority, task.deadline
                              );
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}