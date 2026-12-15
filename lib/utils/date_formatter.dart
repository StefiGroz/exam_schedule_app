const List<String> _weekdays = [
  'понеделник',
  'вторник',
  'среда',
  'четврток',
  'петок',
  'сабота',
  'недела',
];

const List<String> _months = [
  'јануари',
  'февруари',
  'март',
  'април',
  'мај',
  'јуни',
  'јули',
  'август',
  'септември',
  'октомври',
  'ноември',
  'декември',
];

String _two(int n) => n.toString().padLeft(2, '0');

// 14.01.2027
String formatDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

// 09:00
String formatTime(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

// четврток, 14 јануари 2027
String formatFullDate(DateTime d) =>
    '${_weekdays[d.weekday - 1]}, ${d.day} ${_months[d.month - 1]} ${d.year}';

// "X дена, Y часа"
String formatDaysAndHours(Duration difference) {
  final p = difference.abs();
  return '${p.inDays} дена, ${p.inHours % 24} часа';
}
