import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/quotes.dart';
import '../providers/habit_provider.dart';
import '../widgets/habit_item.dart';

class HabitsScreen extends ConsumerWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(habitListProvider);

    // RENK AYARINI BURADA DA YAPIYORUZ (Tasks ile Eşitledik)
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // TasksScreen ile aynı değişkenler:
    final emptyIconColor = isDark ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.4);
    final emptyTitleColor = isDark ? Colors.grey.shade300 : Colors.grey.shade800;
    final emptyTextColor = isDark ? Colors.grey.shade500 : Colors.grey.shade600;

    return habitsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
      data: (habits) {
        // --- BOŞ DURUM (BURASI GÜNCELLENDİ) ---
        if (habits.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // YAPRAK İKONU
                  Icon(Icons.spa, size: 80, color: emptyIconColor),
                  const SizedBox(height: 24),
                  
                  // BAŞLIK
                  Text(
                    "No habits added yet.",
                    style: TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold, 
                      color: emptyTitleColor,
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
                      color: emptyTextColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // --- LİSTE ---
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
          itemCount: habits.length,
          itemBuilder: (context, index) {
            final habit = habits[index];
            return HabitItem(
              habit: habit,
              onToggle: () {
                ref.read(habitListProvider.notifier).toggleToday(habit);
              },
              onDelete: () {
                ref.read(habitListProvider.notifier).deleteHabit(habit.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${habit.title} deleted")),
                );
              },
            );
          },
        );
      },
    );
  }
}