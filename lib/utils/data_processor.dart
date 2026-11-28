import '../models/university.dart';

/// Обробка даних колекціями: Lists, Sets, Maps і звіти.
class DataProcessor {
  static List<int> filterEvenNumbers(List<int> numbers) => numbers.where((n) => n.isEven).toList();

  /// Частота слів без урахування регістру і розділових знаків (кирилиця підтримується).
  static Map<String, int> countWords(String text) {
    final words = text.toLowerCase().split(RegExp(r"[^a-zа-яіїєґ0-9']+")).where((w) => w.isNotEmpty);
    final m = <String, int>{};
    for (final w in words) {
      m.update(w, (c) => c + 1, ifAbsent: () => 1);
    }
    return m;
  }

  static List<Map<String, dynamic>> sortStudentsByGPA(List<Student> students) {
    final sorted = [...students]..sort((a, b) => b.gpa.compareTo(a.gpa));
    return [for (final s in sorted) {'id': s.id, 'name': s.fullName, 'gpa': double.parse(s.gpa.toStringAsFixed(2))}];
  }

  static Set<String> getUniqueSkills(List<Student> students) => students.expand((s) => s.skills).toSet();

  /// Курси, на які записані ВСІ студенти (перетин множин).
  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) return {};
    return students.map((s) => s.enrolledCourses.toSet()).reduce((a, b) => a.intersection(b));
  }

  static Map<String, List<Student>> groupStudentsByYear(List<Student> students) {
    final m = <String, List<Student>>{};
    for (final s in students) {
      m.putIfAbsent('${s.year} курс', () => []).add(s);
    }
    return m;
  }

  static Map<String, double> calculateAverageGradesByCourse(List<Student> students) {
    final sums = <String, List<double>>{};
    for (final s in students) {
      s.grades.forEach((c, g) => sums.putIfAbsent(c, () => []).add(g));
    }
    return sums.map((c, gs) => MapEntry(c, double.parse((gs.reduce((a, b) => a + b) / gs.length).toStringAsFixed(2))));
  }

  /// Зведення по курсах: скільки записано, середній бал, % тих, хто склав.
  static List<Map<String, dynamic>> generateReport(University u) => [
        for (final c in u.courses)
          () {
            final st = u.getStudentsByCourse(c.id);
            final graded = st.where((s) => s.grades.containsKey(c.id)).toList();
            final avg = graded.isEmpty ? 0.0 : graded.map((s) => s.grades[c.id]!).reduce((a, b) => a + b) / graded.length;
            final passed = graded.where((s) => s.grades[c.id]! >= Student.passGrade).length;
            return {
              'course': c.id,
              'name': c.name,
              'enrolled': st.length,
              'avg': double.parse(avg.toStringAsFixed(1)),
              'passRate': graded.isEmpty ? 0 : (passed * 100 / graded.length).round(),
            };
          }(),
      ];

  /// Розбір CSV: id;firstName;lastName;birthDate;year;курс:оцінка|курс:оцінка;навички через кому.
  static List<Student> parseCsv(String csv) {
    final out = <Student>[];
    for (final line in csv.split(RegExp(r'\r?\n')).skip(1).where((l) => l.trim().isNotEmpty)) {
      final f = line.split(';');
      if (f.length < 7) continue;                                       // пошкоджений рядок пропускаємо
      final grades = <String, double>{};
      for (final p in f[5].split('|').where((p) => p.contains(':'))) {
        final kv = p.split(':');
        final g = double.tryParse(kv[1]);
        if (g != null) grades[kv[0]] = g;
      }
      out.add(Student(
        id: f[0], firstName: f[1], lastName: f[2], birthDate: DateTime.parse(f[3]), year: int.tryParse(f[4]) ?? 1,
        enrolledCourses: grades.keys.toList(), grades: grades,
        skills: f[6].split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toSet(),
      ));
    }
    return out;
  }
}
