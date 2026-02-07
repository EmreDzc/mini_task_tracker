import 'dart:math';

class AppQuotes {
  static const List<String> motivation = [
    "A journey of a thousand miles begins with a single step.",
    "Small deeds done are better than great deeds planned.",
    "You don't have to be great to start, but you have to start to be great.",
    "Discipline is the bridge between goals and accomplishment.",
    "Do not wait; the time will never be 'just right'.",
    "Success is the sum of small efforts, repeated day in and day out.",
  ];
  
  static String getRandomQuote() {
    final random = Random();
    return motivation[random.nextInt(motivation.length)];
  }
}