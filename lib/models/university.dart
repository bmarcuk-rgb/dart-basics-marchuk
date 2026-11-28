import 'course.dart';
import 'person.dart';
import 'student.dart';

export 'course.dart';
export 'person.dart';
export 'student.dart';

/// Викладач — другий нащадок Person (наслідування і поліморфізм через role/describe).
class Professor extends Person {
  Professor({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.birthDate,
    required this.department,
    required this.salary,
    List<String>? taughtCourses,
  }) : taughtCourses = taughtCourses ?? [];

  final String department;
  final double salary;
  final List<String> taughtCourses;

  @override
  String get role => 'Викладач';

  @override
  String describe() => '${super.describe()}, кафедра «$department», курсів: ${taughtCourses.length}';

  void assignCourse(String courseId) {
    if (!taughtCourses.contains(courseId)) taughtCourses.add(courseId);
  }
}

/// Університет: CRUD для студентів, пошук, доступні курси, звітність.
class University {
  University({required this.name, List<Student>? students, List<Professor>? professors, List<Course>? courses})
      : students = students ?? [],
        professors = professors ?? [],
        courses = courses ?? [];

  final String name;
  final List<Student> students;
  final List<Professor> professors;
  final List<Course> courses;

  /// Create: повторний id заборонено.
  void addStudent(Student student) {
    if (findStudentById(student.id) != null) throw ArgumentError('Студент ${student.id} вже існує');
    students.add(student);
  }

  /// Delete: повертає true, якщо студента знайдено і видалено.
  bool removeStudent(String studentId) {
    final before = students.length;
    students.removeWhere((s) => s.id == studentId);
    return students.length < before;
  }

  /// Read.
  Student? findStudentById(String id) {
    for (final s in students) {
      if (s.id == id) return s;
    }
    return null;
  }

  Course? findCourse(String id) {
    for (final c in courses) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Update: запис студента на курс з перевіркою передумов.
  bool enroll(String studentId, String courseId) {
    final s = findStudentById(studentId), c = findCourse(courseId);
    if (s == null || c == null || !c.canStudentEnroll(s)) return false;
    s.enrollInCourse(courseId);
    return true;
  }

  List<Student> getStudentsByCourse(String courseId) => students.where((s) => s.enrolledCourses.contains(courseId)).toList();

  /// Курси, на які студент ще не записаний і передумови яких виконав.
  List<Course> getAvailableCoursesForStudent(String studentId) {
    final s = findStudentById(studentId);
    if (s == null) return [];
    return courses.where((c) => !s.enrolledCourses.contains(c.id) && c.canStudentEnroll(s)).toList();
  }

  /// Усі люди університету — одна колекція Person (поліморфізм).
  List<Person> get people => [...professors, ...students];
}
