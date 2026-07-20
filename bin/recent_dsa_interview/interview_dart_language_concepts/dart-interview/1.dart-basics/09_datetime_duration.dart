/*
DateTime & Duration (INTERVIEW)

What it is:
- DateTime: represents a point in time (date + time).
- Duration: represents a span of time (not tied to a calendar date).

Why it matters:
Scheduling, timeouts, measuring elapsed time, and comparing dates
are common in backend, Flutter, and async code.

Common Q&A:
- DateTime.now() → current local time.
- DateTime.utc(...) → UTC time.
- difference() returns Duration between two DateTime values.
- add(Duration) / subtract(Duration) shift a DateTime.
- Duration(days: 1, hours: 2, minutes: 30) for readable spans.
- Compare with isBefore(), isAfter(), or compareTo().
*/

void main() {
  // --- Creating DateTime ---
  final now = DateTime.now();
  final birthday = DateTime(1998, 5, 15);
  final utc = DateTime.utc(2026, 7, 20, 12, 0, 0);

  print('now:    $now');
  print('birthday: $birthday');
  print('utc:    $utc');

  // --- Duration ---
  const oneWeek = Duration(days: 7);
  const twoHours = Duration(hours: 2, minutes: 30);

  print('\nDuration: $oneWeek');
  print('Duration: $twoHours');
  print('In seconds: ${twoHours.inSeconds}');

  // --- difference & add ---
  final age = now.difference(birthday);
  print('\nAge span: ${age.inDays} days');

  final deadline = now.add(const Duration(days: 30));
  print('30 days from now: $deadline');

  final past = now.subtract(const Duration(hours: 5));
  print('5 hours ago: $past');

  // --- Comparison ---
  print('\nIs birthday before now? ${birthday.isBefore(now)}');
  print('Is deadline after now? ${deadline.isAfter(now)}');
}
