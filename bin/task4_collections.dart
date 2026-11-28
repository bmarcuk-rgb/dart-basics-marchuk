// Завдання 4: колекції + аналізатор CSV (data/students.csv → консоль і output/report.csv).
import 'dart:io';

import 'package:dart_basics_marchuk/models/university.dart';
import 'package:dart_basics_marchuk/sample_data.dart';
import 'package:dart_basics_marchuk/utils/data_processor.dart';

void main() {
  print('=== Dart Collections & Data Processing Demo ===');
  final u = buildSampleUniversity();
  demonstrateLists(u.students);
  demonstrateSets(u.students);
  demonstrateMaps(u.students);
  demonstrateAdvancedOperations(u);
  analyzeCsv('data/students.csv', 'output/report.csv');
}

void demonstrateLists(List<Student> st) {
  print('\n--- Lists ---');
  final all = st.expand((s) => s.grades.values).map((g) => g.round()).toList()..sort();
  print('усі оцінки (sorted): $all');
  print('парні: ${DataProcessor.filterEvenNumbers(all)}');
  print('max (reduce): ${all.reduce((a, b) => a > b ? a : b)}, сума (fold): ${all.fold<int>(0, (a, b) => a + b)}');
  print('рейтинг GPA: ${DataProcessor.sortStudentsByGPA(st)}');
}

void demonstrateSets(List<Student> st) {
  print('\n--- Sets ---');
  final a = st[0].skills, b = st[3].skills;
  print('навички всіх: ${DataProcessor.getUniqueSkills(st)}');
  print('${st[0].lastName} ∪ ${st[3].lastName}: ${a.union(b)}; ∩: ${a.intersection(b)}; різниця: ${a.difference(b)}');
  print('курси, спільні для 3-го курсу: ${DataProcessor.findCommonCourses(st.where((s) => s.year == 3).toList())}');
}

void demonstrateMaps(List<Student> st) {
  print('\n--- Maps ---');
  DataProcessor.groupStudentsByYear(st).forEach((y, l) => print('  $y: ${l.map((s) => s.lastName).join(', ')}'));
  print('середні по курсах: ${DataProcessor.calculateAverageGradesByCourse(st)}');
  print('частота слів: ${DataProcessor.countWords('Dart — це мова. Мова Dart проста, а Flutter на Dart!')}');
}

void demonstrateAdvancedOperations(University u) {
  print('\n--- Звіт по курсах ---');
  for (final r in DataProcessor.generateReport(u)) {
    print('  ${r['course'].toString().padRight(5)} ${r['name'].toString().padRight(38)} записано ${r['enrolled']}, середній ${r['avg']}, склали ${r['passRate']} %');
  }
}

void analyzeCsv(String input, String output) {
  print('\n--- Аналізатор CSV: $input ---');
  final st = DataProcessor.parseCsv(File(input).readAsStringSync());
  final top = DataProcessor.sortStudentsByGPA(st).first;
  final risk = st.where((s) => s.grades.values.any((g) => g < Student.passGrade)).map((s) => s.fullName).toList();
  print('рядків: ${st.length}, найкращий: ${top['name']} (${top['gpa']}), мають борги: $risk');
  final avg = DataProcessor.calculateAverageGradesByCourse(st);
  Directory('output').createSync();
  File(output).writeAsStringSync('course;average\n${avg.entries.map((e) => '${e.key};${e.value}').join('\n')}\n');
  print('записано $output: ${avg.length} курсів');
}
