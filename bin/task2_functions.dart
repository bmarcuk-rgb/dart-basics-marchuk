// Завдання 2.2–2.3: функції всіх видів + консольний калькулятор (інтерактивний: --interactive).
import 'dart:io';

import 'package:dart_basics_marchuk/utils/calculator.dart';

void main(List<String> args) {
  print('=== Dart Functions Demo ===');
  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
  runCalculator(interactive: args.contains('--interactive'));
}

void testBasicFunctions() {
  print('\n--- Звичайні функції ---');
  print('calculateSum(17, 25) = ${calculateSum(17, 25)}');
  print('calculateAverage([91, 88, 94, 79]) = ${calculateAverage([91, 88, 94, 79])}');
}

void testAdvancedFunctions() {
  print('\n--- Optional / named параметри, рекурсія ---');
  print(formatName('Богдан', 'Марчук'));
  print(formatName('Богдан', 'Марчук', middleName: 'Ігорович', uppercase: true));
  print('fibonacci(40) = ${fibonacci(40)} (мемоізація), factorial(10) = ${factorial(10)}');
}

void testFunctionalProgramming() {
  print('\n--- Функції як значення, замикання ---');
  final grades = [91, 58, 94, 79, 66];
  int Function(int) curve(int bonus) => (g) => (g + bonus).clamp(0, 100);   // функція, що повертає функцію
  print('map (+5): ${grades.map(curve(5)).toList()}');
  print('where (≥60): ${grades.where((g) => g >= 60).toList()}');
  print('fold (сума): ${grades.fold<int>(0, (s, g) => s + g)}');
  final next = makeCounter(100);
  print('замикання makeCounter(100): ${next()}, ${next()}, ${next()}');
  final ops = <String, int Function(int, int)>{'max': (a, b) => a > b ? a : b, 'min': (a, b) => a < b ? a : b};
  ops.forEach((name, f) => print('$name(91, 58) = ${f(91, 58)}'));
}

void runCalculator({required bool interactive}) {
  print('\n--- Калькулятор (формат «число операція число», операції + - * / % ^) ---');
  final calc = Calculator();
  final inputs = interactive ? <String>[] : ['12 + 30', '7 / 2', '2 ^ 10', '5 / 0', '3 x 4', 'abc + 1'];
  if (interactive) {
    stdout.writeln('Порожній рядок — вихід.');
    while (true) {
      stdout.write('> ');
      final line = stdin.readLineSync();
      if (line == null || line.trim().isEmpty) break;
      print(calc.evaluate(line));
    }
  } else {
    for (final e in inputs) {
      print('$e  →  ${calc.evaluate(e)}');
    }
  }
  print('Історія: ${calc.history.length} обчислень');
}
