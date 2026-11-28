import 'person.dart';

/// Студент: курси, оцінки (0–100), середній бал, навички.
class Student extends Person {
  Student({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.birthDate,
    this.year = 1,
    List<String>? enrolledCourses,
    Map<String, double>? grades,
    Set<String>? skills,
  })  : enrolledCourses = enrolledCourses ?? [],
        grades = grades ?? {},
        skills = skills ?? {};

  static const double passGrade = 60;
  final int year;
  final List<String> enrolledCourses;
  final Map<String, double> grades;
  final Set<String> skills;

  @override
  String get role => 'Студент';

  /// Середній бал за всіма оцінками; 0, якщо оцінок немає.
  double get gpa => grades.isEmpty ? 0 : grades.values.reduce((a, b) => a + b) / grades.length;

  void enrollInCourse(String courseId) {
    if (!enrolledCourses.contains(courseId)) enrolledCourses.add(courseId);
  }

  /// Оцінка можлива лише за курс, на який студент записаний, і лише 0–100.
  void addGrade(String courseId, double grade) {
    if (!enrolledCourses.contains(courseId)) {
      throw StateError('Студент $id не записаний на курс $courseId');
    }
    if (grade < 0 || grade > 100) throw RangeError.range(grade.round(), 0, 100, 'grade');
    grades[courseId] = grade;
  }

  List<String> getPassedCourses() => grades.entries.where((e) => e.value >= passGrade).map((e) => e.key).toList();

  @override
  String toString() => 'Student($id, $fullName, рік $year, GPA ${gpa.toStringAsFixed(1)})';

  Map<String, dynamic> toJson() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'birthDate': birthDate.toIso8601String(),
        'year': year,
        'enrolledCourses': enrolledCourses,
        'grades': grades,
        'skills': skills.toList(),
      };

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as String,
        firstName: json['firstName'] as String,
        lastName: json['lastName'] as String,
        birthDate: DateTime.parse(json['birthDate'] as String),
        year: (json['year'] as num?)?.toInt() ?? 1,
        enrolledCourses: List<String>.from(json['enrolledCourses'] as List? ?? const []),
        grades: (json['grades'] as Map? ?? const {}).map((k, v) => MapEntry(k as String, (v as num).toDouble())),
        skills: Set<String>.from(json['skills'] as List? ?? const []),
      );
}
