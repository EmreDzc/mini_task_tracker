import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/constants/enums.dart'; 
import 'data/models/task_model.dart'; 
import 'data/models/habit_model.dart'; 
import 'core/router/app_router.dart';
import 'presentation/providers/theme_provider.dart';



void main() async {
  // Flutter motorunu başlat
  WidgetsFlutterBinding.ensureInitialized();

  // Hive'ı başlat
  await Hive.initFlutter();

  // Adapter'ları kaydet (generated dosyalar sayesinde)
  Hive.registerAdapter(TaskPriorityAdapter());
  Hive.registerAdapter(TaskModelAdapter());
  Hive.registerAdapter(HabitModelAdapter());

  // Kutuları (Tabloları) aç
  await Hive.openBox<TaskModel>('tasks');
  await Hive.openBox<HabitModel>('habits');

  runApp(
    // Riverpod için uygulamayı ProviderScope ile sarmalıyoruz
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget { // StatelessWidget -> ConsumerWidget oldu
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Tema modunu dinle
    final themeMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'Mini Task & Habit Tracker',
      debugShowCheckedModeBanner: false,
      
      // --- TEMA AYARLARI ---
      themeMode: themeMode, // Dinamik değişecek
      
      // Aydınlık Tema
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
      ),
      
      // Karanlık Tema
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple, 
          brightness: Brightness.dark, // Kritik nokta
        ),
        useMaterial3: true,
        // Dark mode için input ayarı
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade800,
        ),
      ),
      
      routerConfig: router,
    );
  }
}