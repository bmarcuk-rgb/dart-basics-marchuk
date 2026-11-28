// Завдання 5: Future, Stream, файли JSON, обробка помилок, тайм-аути, послідовно vs паралельно.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dart_basics_marchuk/models/student.dart';
import 'package:dart_basics_marchuk/sample_data.dart';

Future<void> main() async {
  print('=== Dart Async Programming Demo ===');
  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();
}

/// Симуляція запиту до API: 300 мс; невідомий id — помилка.
Future<String> fetchStudentData(String studentId) async {
  await Future.delayed(const Duration(milliseconds: 300));
  final s = buildSampleUniversity().findStudentById(studentId);
  if (s == null) throw StateError('студента $studentId не знайдено');
  return '${s.fullName}, GPA ${s.gpa.toStringAsFixed(1)}';
}

Future<void> saveStudentsToFile(List<Student> students, String filename) async {
  final f = File(filename);
  await f.parent.create(recursive: true);
  await f.writeAsString(const JsonEncoder.withIndent('  ').convert(students.map((s) => s.toJson()).toList()));
}

Future<List<Student>> loadStudentsFromFile(String filename) async {
  final raw = await File(filename).readAsString();
  return (jsonDecode(raw) as List).map((j) => Student.fromJson(j as Map<String, dynamic>)).toList();
}

Stream<Student> studentStream() async* {
  for (final s in buildSampleUniversity().students) {
    await Future.delayed(const Duration(milliseconds: 100));
    yield s;
  }
}

Future<void> demonstrateFutures() async {
  print('\n--- Futures ---');
  final ids = ['S01', 'S02', 'S04'];
  var sw = Stopwatch()..start();
  for (final id in ids) {
    await fetchStudentData(id);
  }
  final seq = sw.elapsedMilliseconds;
  sw = Stopwatch()..start();
  final all = await Future.wait(ids.map(fetchStudentData));
  final par = sw.elapsedMilliseconds;
  print('Future.wait: $all');
  print('продуктивність: послідовно $seq мс, паралельно $par мс (у ${(seq / par).toStringAsFixed(1)} раза швидше)');
  try {
    await fetchStudentData('S99');
  } on StateError catch (e) {
    print('обробка помилки: ${e.message}');
  }
  try {
    await fetchStudentData('S01').timeout(const Duration(milliseconds: 100));
  } on TimeoutException {
    print('тайм-аут: відповідь довша за 100 мс — запит скасовано');
  }
}

Future<void> demonstrateStreams() async {
  print('\n--- Streams ---');
  final honors = await studentStream().where((s) => s.gpa >= 85).map((s) => '${s.lastName} (${s.gpa.toStringAsFixed(1)})').toList();
  print('stream → where → map: відмінники $honors');
  final ctrl = StreamController<int>();
  final sub = ctrl.stream.listen((v) => print('  listen: отримано $v'), onDone: () => print('  потік закрито'));
  for (final v in [91, 88, 94]) {
    ctrl.add(v);
  }
  await ctrl.close();
  await sub.asFuture<void>();
  final periodic = await Stream.periodic(const Duration(milliseconds: 50), (i) => i * i).take(5).toList();
  print('Stream.periodic.take(5): $periodic');
}

Future<void> demonstrateFileOperations() async {
  print('\n--- Файли ---');
  final students = buildSampleUniversity().students;
  await saveStudentsToFile(students, 'output/students.json');
  final loaded = await loadStudentsFromFile('output/students.json');
  print('збережено і прочитано ${loaded.length} студентів, перший: ${loaded.first}');
  try {
    await loadStudentsFromFile('output/nope.json');
  } on FileSystemException catch (e) {
    print('помилка файлу оброблена: ${e.osError?.message ?? e.message}');
  }
}
