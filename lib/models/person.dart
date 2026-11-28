/// Базовий клас для всіх людей університету (інкапсуляція спільних полів і віку).
abstract class Person {
  Person({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
  });

  final String id;
  final String firstName;
  final String lastName;
  final DateTime birthDate;

  String get fullName => '$firstName $lastName';

  /// Повних років на сьогодні (або на [today] для тестів).
  int ageOn(DateTime today) {
    var a = today.year - birthDate.year;
    if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) a--;
    return a;
  }

  int get age => ageOn(DateTime.now());

  /// Поліморфізм: кожен підклас сам каже, хто він.
  String get role;

  String describe() => '$role $fullName ($age р.)';
}
