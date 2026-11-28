import 'models/university.dart';

/// Демонстраційний університет (вигадані люди, реальні назви дисциплін курсу ІПЗ).
University buildSampleUniversity() {
  final u = University(name: 'Фаховий коледж, спеціальність «Інженерія ПЗ»');
  u.courses.addAll([
    Course(id: 'PRG1', name: 'Основи програмування', description: 'Алгоритми, C#', credits: 5, instructor: 'Костіков О. А.'),
    Course(id: 'DART', name: 'Програмування для мобільних платформ', description: 'Dart і Flutter', credits: 4, instructor: 'Клименко О. А.', prerequisites: ['PRG1']),
    Course(id: 'IOT', name: 'Технології IoT', description: 'MQTT, openHAB', credits: 4, instructor: 'Клименко О. А.', prerequisites: ['PRG1']),
    Course(id: 'NET', name: 'Адміністрування мереж', description: 'Packet Tracer', credits: 3, instructor: 'Кравець В. П.'),
    Course(id: 'QA', name: 'Тестування ПЗ', description: 'Тест-кейси, автотести', credits: 3, instructor: 'Литвин Н. С.', prerequisites: ['PRG1', 'DART']),
  ]);
  u.professors.addAll([
    Professor(id: 'P1', firstName: 'Олександр', lastName: 'Клименко', birthDate: DateTime(1978, 3, 14), department: 'Програмної інженерії', salary: 28500, taughtCourses: ['DART', 'IOT']),
    Professor(id: 'P2', firstName: 'Наталія', lastName: 'Литвин', birthDate: DateTime(1985, 11, 2), department: 'Якості ПЗ', salary: 26200, taughtCourses: ['QA']),
  ]);
  final data = [
    ['S01', 'Богдан', 'Марчук', DateTime(2006, 5, 17), 3, {'PRG1': 91.0, 'DART': 88.0, 'IOT': 94.0, 'NET': 79.0}, {'Dart', 'Flutter', 'MQTT', 'Git'}],
    ['S02', 'Олена', 'Гнатюк', DateTime(2006, 9, 3), 3, {'PRG1': 84.0, 'DART': 72.0, 'NET': 90.0}, {'Dart', 'SQL', 'Figma'}],
    ['S03', 'Ігор', 'Савчук', DateTime(2007, 1, 28), 2, {'PRG1': 58.0, 'NET': 66.0}, {'C#', 'Linux'}],
    ['S04', 'Марта', 'Ковальчук', DateTime(2005, 12, 11), 3, {'PRG1': 97.0, 'DART': 95.0, 'IOT': 89.0, 'QA': 92.0}, {'Dart', 'Flutter', 'Testing'}],
    ['S05', 'Денис', 'Бойчук', DateTime(2007, 6, 30), 2, {'PRG1': 76.0, 'IOT': 61.0}, {'Python', 'MQTT'}],
  ];
  for (final d in data) {
    final g = d[5] as Map<String, double>;
    u.addStudent(Student(id: d[0] as String, firstName: d[1] as String, lastName: d[2] as String, birthDate: d[3] as DateTime, year: d[4] as int, enrolledCourses: g.keys.toList(), grades: Map.of(g), skills: d[6] as Set<String>));
  }
  return u;
}
