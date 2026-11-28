import 'package:dart_basics_marchuk/sample_data.dart';
import 'package:dart_basics_marchuk/utils/calculator.dart';
import 'package:dart_basics_marchuk/utils/data_processor.dart';
import 'package:test/test.dart';

void main() {
  group('функції', () {
    test('sum, average, formatName', () {
      expect(calculateSum(2, 3), 5);
      expect(calculateAverage([]), 0);
      expect(calculateAverage([1, 2, 3]), 2);
      expect(formatName('Богдан', 'Марчук', middleName: 'Ігорович', uppercase: true), 'МАРЧУК БОГДАН ІГОРОВИЧ');
    });
    test('рекурсія і помилки', () {
      expect(fibonacci(50), 12586269025);
      expect(factorial(5), 120);
      expect(() => factorial(-1), throwsArgumentError);
    });
    test('замикання зберігає стан', () {
      final c = makeCounter();
      c();
      expect(c(), 2);
    });
  });

  group('Calculator', () {
    final calc = Calculator();
    test('операції і помилки без винятків', () {
      expect(calc.evaluate('12 + 30'), '42');
      expect(calc.evaluate('7 / 2'), '3.5000');
      expect(calc.evaluate('2 ^ -1'), '0.5000');
      expect(calc.evaluate('5 / 0'), 'помилка: ділення на нуль');
      expect(calc.evaluate('3 x 4'), startsWith('помилка: невідома операція'));
      expect(calc.evaluate('1 +'), startsWith('помилка: формат'));
      expect(calc.history.length, 6);
    });
  });

  group('DataProcessor', () {
    final st = buildSampleUniversity().students;
    test('парні, частота слів (кирилиця)', () {
      expect(DataProcessor.filterEvenNumbers([1, 2, 3, 4]), [2, 4]);
      expect(DataProcessor.countWords('Мова Dart, мова!')['мова'], 2);
    });
    test('сортування за GPA, групування, перетин', () {
      expect(DataProcessor.sortStudentsByGPA(st).first['id'], 'S04');
      expect(DataProcessor.groupStudentsByYear(st)['3 курс']!.length, 3);
      expect(DataProcessor.findCommonCourses(st), {'PRG1'});
      expect(DataProcessor.getUniqueSkills(st), contains('MQTT'));
    });
    test('звіт по курсах і CSV з пошкодженим рядком', () {
      final rep = DataProcessor.generateReport(buildSampleUniversity());
      expect(rep.firstWhere((r) => r['course'] == 'PRG1')['passRate'], 80);
      final parsed = DataProcessor.parseCsv('h\nA;Іван;Іванов;2006-01-01;2;PRG1:70|NET:55;Dart\nbroken;line\n');
      expect(parsed.length, 1);
      expect(parsed.first.grades['NET'], 55);
    });
  });
}
