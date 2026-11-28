import 'package:dart_basics_marchuk/models/university.dart';
import 'package:dart_basics_marchuk/sample_data.dart';
import 'package:test/test.dart';

void main() {
  late University u;
  setUp(() => u = buildSampleUniversity());

  group('Student', () {
    test('fullName, gpa, складені курси', () {
      final s = u.findStudentById('S01')!;
      expect(s.fullName, 'Богдан Марчук');
      expect(s.gpa, closeTo(88.0, 0.01));
      expect(s.getPassedCourses(), containsAll(['PRG1', 'DART', 'IOT', 'NET']));
    });
    test('вік з урахуванням дня народження', () {
      final s = u.findStudentById('S01')!;
      expect(s.ageOn(DateTime(2026, 5, 16)), 19);
      expect(s.ageOn(DateTime(2026, 5, 17)), 20);
    });
    test('оцінка лише за записаний курс і в межах 0–100', () {
      final s = u.findStudentById('S03')!;
      expect(() => s.addGrade('IOT', 80), throwsStateError);
      expect(() => s.addGrade('NET', 120), throwsRangeError);
    });
    test('JSON туди й назад', () {
      final s = u.findStudentById('S04')!;
      final copy = Student.fromJson(s.toJson());
      expect(copy.grades, s.grades);
      expect(copy.skills, s.skills);
    });
    test('gpa порожнього студента = 0', () {
      expect(Student(id: 'x', firstName: 'a', lastName: 'b', birthDate: DateTime(2000)).gpa, 0);
    });
  });

  group('University CRUD і передумови', () {
    test('дубль id заборонено, видалення працює один раз', () {
      expect(() => u.addStudent(u.students.first), throwsArgumentError);
      expect(u.removeStudent('S02'), isTrue);
      expect(u.removeStudent('S02'), isFalse);
    });
    test('без PRG1 на DART не записатись', () {
      u.addStudent(Student(id: 'N', firstName: 'a', lastName: 'b', birthDate: DateTime(2008), year: 1));
      expect(u.enroll('N', 'DART'), isFalse);
      expect(u.enroll('N', 'PRG1'), isTrue);
      u.findStudentById('N')!.addGrade('PRG1', 70);
      expect(u.getAvailableCoursesForStudent('N').map((c) => c.id), containsAll(['DART', 'IOT', 'NET']));
    });
    test('поліморфізм: різні ролі в одному списку', () {
      expect(u.people.map((p) => p.role).toSet(), {'Викладач', 'Студент'});
      expect(u.professors.first.describe(), contains('кафедра'));
    });
  });
}
