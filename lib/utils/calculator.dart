/// Калькулятор з історією і зрозумілими помилками (без винятків для користувача).
class Calculator {
  final List<String> _history = [];
  List<String> get history => List.unmodifiable(_history);

  static final Map<String, double Function(double, double)> _ops = {
    '+': (a, b) => a + b,
    '-': (a, b) => a - b,
    '*': (a, b) => a * b,
    '/': (a, b) => b == 0 ? throw ArgumentError('ділення на нуль') : a / b,
    '%': (a, b) => b == 0 ? throw ArgumentError('ділення на нуль') : a % b,
    '^': (a, b) {
      var r = 1.0;
      for (var i = 0; i < b.abs().toInt(); i++) {
        r *= a;
      }
      return b < 0 ? 1 / r : r;
    },
  };

  /// Обчислює вираз виду «12 + 3». Повертає рядок з результатом або з помилкою.
  String evaluate(String expression) {
    final parts = expression.trim().split(RegExp(r'\s+'));
    if (parts.length != 3) return _log(expression, 'помилка: формат «число операція число»');
    final a = double.tryParse(parts[0].replaceAll(',', '.')), b = double.tryParse(parts[2].replaceAll(',', '.'));
    final op = _ops[parts[1]];
    if (a == null || b == null) return _log(expression, 'помилка: не число');
    if (op == null) return _log(expression, 'помилка: невідома операція «${parts[1]}»');
    try {
      final r = op(a, b);
      return _log(expression, r == r.roundToDouble() ? r.toInt().toString() : r.toStringAsFixed(4));
    } on ArgumentError catch (e) {
      return _log(expression, 'помилка: ${e.message}');
    }
  }

  String _log(String expr, String result) {
    _history.add('$expr = $result');
    return result;
  }
}

int calculateSum(int a, int b) => a + b;

double calculateAverage(List<double> numbers) => numbers.isEmpty ? 0 : numbers.reduce((a, b) => a + b) / numbers.length;

String formatName(String firstName, String lastName, {String? middleName, bool uppercase = false}) {
  final name = [lastName, firstName, if (middleName != null && middleName.isNotEmpty) middleName].join(' ');
  return uppercase ? name.toUpperCase() : name;
}

/// Фібоначчі з мемоізацією — рекурсія без експоненційного часу.
int fibonacci(int n, [Map<int, int>? memo]) {
  if (n < 0) throw ArgumentError.value(n, 'n', 'має бути ≥ 0');
  if (n < 2) return n;
  memo ??= {};
  return memo[n] ??= fibonacci(n - 1, memo) + fibonacci(n - 2, memo);
}

int factorial(int n) {
  if (n < 0) throw ArgumentError.value(n, 'n', 'має бути ≥ 0');
  return n <= 1 ? 1 : n * factorial(n - 1);
}

/// Замикання: лічильник, що пам'ятає свій стан між викликами.
int Function() makeCounter([int start = 0]) {
  var c = start;
  return () => ++c;
}
