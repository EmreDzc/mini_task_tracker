import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/habit_provider.dart';

class AddHabitSheet extends ConsumerStatefulWidget {
  const AddHabitSheet({super.key});

  @override
  ConsumerState<AddHabitSheet> createState() => _AddHabitSheetState();
}

class _AddHabitSheetState extends ConsumerState<AddHabitSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  
  // Varsayılan hedef: 21 Gün (Alışkanlık kazanma süresi genelde 21 gündür)
  int _targetDays = 21; 

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Riverpod üzerinden ekle
      ref.read(habitListProvider.notifier).addHabit(
        _titleController.text.trim(),
        _targetDays,
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardPadding = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 16, 
        right: 16, 
        top: 16, 
        bottom: keyboardPadding + 16
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center( // Ortalamak için Center ekledik
              child: Text(
                'Start New Habit',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 61, 61, 61) , 
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // --- Ad ---
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Habit Name *',
                hintText: 'Ex: Drink 2L Water',
                prefixIcon: Icon(Icons.edit),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // --- Hedef Gün Sayısı ---
            const Text("Target Days:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [7, 21, 30, 90].map((days) {
                final isSelected = _targetDays == days;
                return ChoiceChip(
                  label: Text("$days Days"),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _targetDays = days;
                      });
                    }
                  },
                  selectedColor: Colors.deepPurple.shade100,
                );
              }).toList(),
            ),
            
            const SizedBox(height: 24),

            // --- Kaydet Butonu ---
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.add_task),
                label: const Text("Set Goal"),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}