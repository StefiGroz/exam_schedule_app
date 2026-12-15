import '../models/exam.dart';

// DateTime(година, месец, ден, час, минута)
final List<Exam> allExams = [
  Exam(
    subjectName: 'Структурно програмирање',
    dateTime: DateTime(2027, 1, 14, 9, 0),
    rooms: ['Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Линеарна алгебра',
    dateTime: DateTime(2026, 11, 19, 10, 0),
    rooms: ['Амфитеатар 1'],
  ),
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 25, 12, 0),
    rooms: ['Лаб 138', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 4, 8, 30),
    rooms: ['Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Анализа и дизајн на софтвер',
    dateTime: DateTime(2026, 12, 17, 15, 0),
    rooms: ['Лаб 117', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Напредно програмирање',
    dateTime: DateTime(2026, 11, 26, 13, 30),
    rooms: ['Барака 2.1', 'Барака 2.2'],
  ),
  Exam(
    subjectName: 'Интернет технологии',
    dateTime: DateTime(2027, 1, 8, 11, 0),
    rooms: ['Лаб 2'],
  ),
  Exam(
    subjectName: 'Дистрибуирани системи',
    dateTime: DateTime(2026, 12, 23, 9, 30),
    rooms: ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Машинско учење',
    dateTime: DateTime(2027, 2, 2, 14, 0),
    rooms: ['Лаб 138', 'Лаб 117', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Компјутерска безбедност',
    dateTime: DateTime(2026, 12, 11, 16, 0),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Информациски системи',
    dateTime: DateTime(2027, 2, 10, 10, 30),
    rooms: ['Лаб 13', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Пресметување во облак',
    dateTime: DateTime(2026, 11, 12, 12, 0),
    rooms: ['Барака 3.1'],
  ),
];

// Враќа сортирана копија (хронолошки по датум).
List<Exam> sortExamsChronologically(List<Exam> exams) {
  final sorted = List<Exam>.of(exams);
  sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  return sorted;
}
