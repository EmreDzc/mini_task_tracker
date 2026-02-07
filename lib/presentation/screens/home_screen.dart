import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';
import 'tasks_screen.dart'; 
import 'habits_screen.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/add_habit_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key}); 

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    TasksScreen(),
    HabitsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.deepPurple.shade100,
        image: DecorationImage(
          image: const AssetImage('assets/images/background.png'),
          fit: BoxFit.cover,
          colorFilter: isDark 
              ? ColorFilter.mode(Colors.black.withOpacity(0.8), BlendMode.darken) 
              : null,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        
        // --- GÖVDE ---
        body: SafeArea(
          child: Column(
            children: [
              // Üst Başlık
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: SizedBox(
                  height: 60,
                  child: Stack(
                    children: [
                      Center(
                        child: Text(
                          _currentIndex == 0 ? 'My Tasks' : 'My Habits',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: Container(
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[800] : Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: Icon(
                                isDark ? Icons.dark_mode : Icons.light_mode,
                                color: isDark ? Colors.white : Colors.black,
                              ),
                              onPressed: () {
                                ref.read(themeProvider.notifier).toggleTheme();
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // İçerik
              Expanded(
                child: _pages[_currentIndex],
              ),
            ],
          ),
        ),
        
        // --- ARTI BUTONU (Standart Yerinde) ---
        // Location satırını sildik, böylece sağ alta geri döndü.
        floatingActionButton: FloatingActionButton(
          backgroundColor: isDark ? Colors.indigoAccent : Colors.deepPurple.shade100,
          foregroundColor: isDark ? Colors.white : Colors.deepPurple.shade900,
          elevation: 4,
          shape: const CircleBorder(), // Yuvarlak
          onPressed: () {
            if (_currentIndex == 0) {
               showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => const AddTaskSheet(),
              );
            } else {
               showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => const AddHabitSheet(),
              );
            }
          },
          child: Icon(_currentIndex == 0 ? Icons.add : Icons.post_add, size: 28),
        ),
        
        // --- MODERN ALT BAR (Aşağıda ve Yuvarlak) ---
        bottomNavigationBar: SafeArea(
          child: Container(
            height: 65, // Yüksekliği ideal boyuta çektik
            // Margin'i azalttık ki çok yukarı kaçmasın, ama kenarlardan boşluk kalsın
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 10), 
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              borderRadius: BorderRadius.circular(24), // Modern yuvarlatma
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              // SpaceAround kullanarak ikonları dengeli dağıtıyoruz
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  context: context,
                  icon: Icons.check_circle_outline,
                  activeIcon: Icons.check_circle,
                  label: "Tasks",
                  index: 0,
                  isSelected: _currentIndex == 0,
                  isDark: isDark,
                ),
                _buildNavItem(
                  context: context,
                  icon: Icons.calendar_today_outlined,
                  activeIcon: Icons.calendar_today,
                  label: "Habits",
                  index: 1,
                  isSelected: _currentIndex == 1,
                  isDark: isDark,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Menü Elemanı Widget'ı (Aynı kaldı)
  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required bool isSelected,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected 
              ? (isDark ? Colors.indigoAccent.withOpacity(0.2) : Colors.deepPurple.shade50)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected 
                  ? (isDark ? Colors.indigoAccent : Colors.deepPurple)
                  : Colors.grey,
              size: 26,
            ),
            if (isSelected) 
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.indigoAccent : Colors.deepPurple,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}