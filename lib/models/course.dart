import 'student.dart';

/// Навчальний курс із передумовами (prerequisites).
class Course {
  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.credits,
    required this.instructor,
    List<String>? prerequisites,
  }) : prerequisites = prerequisites ?? [];

  final String id;
  final String name;
  final String description;
  final int credits;
  final String instructor;
  final List<String> prerequisites;

  bool hasPrerequisites() => prerequisites.isNotEmpty;

  /// Записатись можна, якщо всі передумови складені (оцінка ≥ 60).
  bool canStudentEnroll(Student student) => prerequisites.every(student.getPassedCourses().contains);

  @override
  String toString() => '$id «$name» ($credits кр., $instructor)${hasPrerequisites() ? ' ← ${prerequisites.join(', ')}' : ''}';
}
