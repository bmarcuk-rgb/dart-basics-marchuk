// Завдання 3: ООП — університет: наслідування, поліморфізм, CRUD.
import 'package:dart_basics_marchuk/models/university.dart';
import 'package:dart_basics_marchuk/sample_data.dart';

void main() {
  print('=== University Management System ===');
  final u = buildSampleUniversity();
  print('\n${u.name}: ${u.students.length} студентів, ${u.professors.length} викладачів, ${u.courses.length} курсів');

  print('\n--- Поліморфізм: List<Person> ---');
  for (final p in u.people) {
    print('  ${p.describe()}');
  }

  print('\n--- Курси і передумови ---');
  for (final c in u.courses) {
    print('  $c');
  }

  print('\n--- CRUD ---');
  final newbie = Student(id: 'S06', firstName: 'Тарас', lastName: 'Мельник', birthDate: DateTime(2008, 2, 9), year: 1);
  u.addStudent(newbie);
  print('Create: додано ${newbie.fullName}; студентів ${u.students.length}');
  try {
    u.addStudent(newbie);
  } on ArgumentError catch (e) {
    print('Create (дубль): ${e.message}');
  }
  print('Read: ${u.findStudentById('S01')}');
  print('Update: запис S06 на DART без PRG1 → ${u.enroll('S06', 'DART') ? 'так' : 'відмовлено (немає передумови PRG1)'}');
  print('Update: запис S06 на PRG1 → ${u.enroll('S06', 'PRG1')}');
  u.findStudentById('S06')!.addGrade('PRG1', 74);
  print('        після оцінки 74 за PRG1 доступні: ${u.getAvailableCoursesForStudent('S06').map((c) => c.id).toList()}');
  try {
    u.findStudentById('S06')!.addGrade('IOT', 90);
  } on StateError catch (e) {
    print('Валідація: ${e.message}');
  }
  print('Delete: S03 → ${u.removeStudent('S03')}, повторно → ${u.removeStudent('S03')}; студентів ${u.students.length}');

  print('\n--- Бізнес-логіка ---');
  final m = u.findStudentById('S01')!;
  print('${m.fullName}: вік ${m.age}, GPA ${m.gpa.toStringAsFixed(2)}, складені ${m.getPassedCourses()}');
  print('Студенти курсу IOT: ${u.getStudentsByCourse('IOT').map((s) => s.lastName).toList()}');
  print('JSON: ${m.toJson()}');
  print('fromJson(toJson()) == той самий студент: ${Student.fromJson(m.toJson()).toString() == m.toString()}');
}
