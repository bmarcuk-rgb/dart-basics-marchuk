# dart-basics-marchuk — основи мови Dart

**Практична робота 4.** Основи мови Dart · «Програмування для мобільних платформ»
**Виконав:** Марчук Богдан Ігорович, група АЛК-43 · **Викладач:** О. А. Клименко

П'ять консольних програм на Dart (по одній на завдання), система управління університетом з наслідуванням і поліморфізмом, обробка колекцій і CSV, асинхронні операції з файлами, 15 тестів.

## Встановлення Dart SDK

1. Встановити Flutter (містить Dart) або окремо Dart SDK: https://dart.dev/get-dart (Windows: `choco install dart-sdk` або архів SDK і шлях `…\dart-sdk\bin` у PATH).
2. Перевірити: `dart --version` (робота виконана на Dart 3, див. `docs/shots/analyze.png`).
3. У теці проєкту: `dart pub get`.

## Запуск

| Команда | Що показує |
|---|---|
| `dart run bin/task1_variables.dart` | числа, рядки, логіка, колекції, null safety (`?`, `??`, `??=`, `!`, `late`) |
| `dart run bin/task2_functions.dart` | звичайні, optional/named, рекурсивні функції, функції вищого порядку, замикання + калькулятор |
| `dart run bin/task2_functions.dart --interactive` | калькулятор у режимі діалогу (`12 + 30`, порожній рядок — вихід) |
| `dart run bin/task3_classes.dart` | університет: Person → Student / Professor, CRUD, передумови курсів, JSON |
| `dart run bin/task4_collections.dart` | Lists, Sets, Maps, звіт по курсах, аналізатор `data/students.csv` → `output/report.csv` |
| `dart run bin/task5_async.dart` | Future.wait, тайм-аут, помилки, Stream, JSON-файли, порівняння послідовно/паралельно |
| `dart test` | 15 тестів моделей і утиліт |
| `dart analyze` | No issues found! |

## Структура

```
bin/      task1_variables.dart … task5_async.dart
lib/
  models/  person.dart (abstract), student.dart, course.dart, university.dart (Professor, University)
  utils/   calculator.dart (функції + Calculator), data_processor.dart
  sample_data.dart
data/     students.csv (вхідні дані з одним пошкодженим рядком)
test/     models_test.dart, utils_test.dart
docs/     вивід програм (*.txt) і скриншоти (shots/)
```

## UML

```mermaid
classDiagram
  class Person {
    <<abstract>>
    +String id
    +String firstName
    +String lastName
    +DateTime birthDate
    +fullName String
    +ageOn(DateTime) int
    +role String*
    +describe() String
  }
  class Student {
    +int year
    +List~String~ enrolledCourses
    +Map~String,double~ grades
    +Set~String~ skills
    +gpa double
    +enrollInCourse(id)
    +addGrade(id, grade)
    +getPassedCourses() List
    +toJson() / fromJson()
  }
  class Professor {
    +String department
    +double salary
    +List~String~ taughtCourses
    +assignCourse(id)
  }
  class Course {
    +String id
    +int credits
    +List~String~ prerequisites
    +canStudentEnroll(Student) bool
  }
  class University {
    +addStudent() / removeStudent() / findStudentById()
    +enroll(studentId, courseId) bool
    +getStudentsByCourse() / getAvailableCoursesForStudent()
    +people List~Person~
  }
  Person <|-- Student
  Person <|-- Professor
  University "1" o-- "*" Student
  University "1" o-- "*" Professor
  University "1" o-- "*" Course
  Course ..> Student : перевіряє передумови
```

## Приклади використання

```dart
final u = buildSampleUniversity();
u.addStudent(Student(id: 'S06', firstName: 'Тарас', lastName: 'Мельник', birthDate: DateTime(2008, 2, 9)));
u.enroll('S06', 'DART');          // false — немає складеного PRG1
u.enroll('S06', 'PRG1');          // true
u.findStudentById('S06')!.addGrade('PRG1', 74);
u.getAvailableCoursesForStudent('S06');   // DART, IOT, NET
for (final p in u.people) print(p.describe());   // поліморфізм

Calculator().evaluate('5 / 0');   // 'помилка: ділення на нуль' — без винятку
DataProcessor.sortStudentsByGPA(u.students);
await Future.wait(ids.map(fetchStudentData));    // паралельні запити
```

## Результати (скриншоти в `docs/shots/`)

- **Завдання 2:** усі базові типи і null safety; функції — `fibonacci(40)` з мемоізацією миттєво, замикання `makeCounter`.
- **Калькулятор:** 6 виразів, включно з діленням на нуль, невідомою операцією і не-числом — зрозумілі повідомлення замість падіння програми.
- **Завдання 3:** CRUD з валідацією (дубль id, оцінка за незаписаний курс), передумови курсів, JSON туди й назад.
- **Завдання 4:** аналізатор CSV пропускає пошкоджений рядок, знаходить найкращого і боржників, пише `output/report.csv`.
- **Завдання 5 (продуктивність):** 3 запити послідовно — ~950 мс, через `Future.wait` — ~320 мс, тобто втричі швидше; тайм-аут і помилка файлу обробляються.

## Труднощі та розв'язання

- `Set` з однаковими літералами аналізатор вважає помилкою → демонстрація дубля через `..add()`.
- Рекурсивний `fibonacci(40)` без кешу рахувався секунди → мемоізація в `Map`.
- `countWords` спершу не рахував українські слова (`\w` — тільки латиниця) → власний клас символів з `а-яіїєґ`.
- Пошкоджені рядки CSV валили програму → рядки з неповними полями пропускаються.

## Використання інструментів ШІ

Назва інструменту: Claude (Anthropic), ШІ-асистент.

Мета використання: допомога в підборі регулярного виразу з підтримкою кирилиці для підрахунку слів, оптимізації рекурсивної функції Фібоначчі через мемоізацію та оформленні UML-діаграми в синтаксисі Mermaid.

Текстові запити: «Підкажи регулярний вираз у Dart для коректного підрахунку слів з урахуванням українських літер (а-я, і, ї, є, ґ)», «Як оптимізувати обчислення fibonacci(40) на Dart за допомогою Map для мемоізації?».

Що увійшло до роботи: регулярний вираз для методу countWords, приклад кешування результатів для рекурсії та розмітка UML-діаграми класів у README.md. Уся структура проєкту, п'ять консольних сценаріїв (task1–task5), об'єктна модель університету (Person, Student, Professor, Course, University), обробка пошкоджених рядків у CSV, асинхронні операції та 15 тестів виконані мною самостійно.

Власне доопрацювання: згенерований регулярний вираз та кеш для Фібоначчі інтегровано в утиліти (calculator.dart, data_processor.dart), протестовано обробку помилкових випадків (ділення на нуль, неповні записи в students.csv, тайм-аути) та перевірено весь проєкт статичним аналізатором (dart analyze) без участі ШІ.
