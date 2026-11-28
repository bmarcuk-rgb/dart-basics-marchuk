// Завдання 2.1: базові типи Dart, колекції, null safety.
void main() {
  print('=== Dart Variables & Types Demo ===');
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}

void demonstrateNumbers() {
  print('\n--- Числа ---');
  const int credits = 4;
  const double grade = 88.5;
  num mixed = credits;
  mixed += 0.5;                                         // num приймає і int, і double
  print('int $credits, double $grade, num $mixed (${mixed.runtimeType})');
  print('7 ~/ 2 = ${7 ~/ 2}, 7 % 2 = ${7 % 2}, 7 / 2 = ${7 / 2}');
  print('int.parse("42") + 1 = ${int.parse('42') + 1}; double.tryParse("x") = ${double.tryParse('x')}');
  print('88.5.round() = ${grade.round()}, toStringAsFixed(1) = ${(2 / 3).toStringAsFixed(1)}, 255 у hex = ${255.toRadixString(16)}');
}

void demonstrateStrings() {
  print('\n--- Рядки ---');
  const name = 'Богдан';
  final greeting = 'Привіт, $name! Довжина імені: ${name.length}';
  const multi = '''Багаторядковий
  рядок у Dart''';
  print(greeting);
  print(multi);
  print('Екранування: \'лапки\', табуляція[\t], сирий рядок: ${r'C:\new\table'}');
  print('upper: ${name.toUpperCase()}, contains("дан"): ${name.contains('дан')}, split: ${'a,b,c'.split(',')}');
  final sb = StringBuffer()..writeAll(['Dart', 'Flutter', 'MQTT'], ' · ');
  print('StringBuffer: $sb');
}

void demonstrateBooleans() {
  print('\n--- Логіка ---');
  const passed = 88.5 >= 60, honors = 88.5 >= 90;
  print('склав: $passed, з відзнакою: $honors, склав && !відзнака: ${passed && !honors}');
  print('тернарний: ${honors ? 'відмінно' : passed ? 'зараховано' : 'незараховано'}');
}

void demonstrateCollections() {
  print('\n--- Колекції ---');
  final List<int> grades = [91, 88, 94, 79];
  final Set<String> skills = {'Dart', 'Git'}..add('Dart');          // повторне додавання ігнорується
  final Map<String, int> credits = {'DART': 4, 'IOT': 4, 'NET': 3};
  print('List $grades, сума ${grades.reduce((a, b) => a + b)}');
  print('Set $skills (розмір ${skills.length})');
  print('Map $credits, кредитів усього ${credits.values.fold(0, (a, b) => a + b)}');
  print('collection if/for: ${[for (final g in grades) if (g >= 90) 'A:$g']}, spread: ${[...grades.take(2), 100]}');
}

void demonstrateNullSafety() {
  print('\n--- Null safety ---');
  String? middleName = DateTime.now().year > 3000 ? 'X' : null;   // може бути null (значення відоме лише під час виконання)
  print('middleName ?? "—": ${middleName ?? '—'}, довжина ?.: ${middleName?.length}');
  middleName ??= 'Ігорович';
  print('після ??=: $middleName, довжина: ${middleName.length}');
  late final String lazy = _expensive();               // обчислюється при першому зверненні
  print('late: $lazy');
  final Map<String, int?> maybe = {'a': 1, 'b': null};
  print('maybe["b"] ?? 0 = ${maybe['b'] ?? 0}, maybe["a"]! = ${maybe['a']!}');
}

String _expensive() => 'обчислено ліниво';
