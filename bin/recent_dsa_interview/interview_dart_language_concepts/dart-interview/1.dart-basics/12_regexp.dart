/*
RegExp — Regular Expressions (INTERVIEW)

What it is:
RegExp defines a pattern to match, search, or extract parts of strings.

Why it matters:
Validation (email, phone), parsing log lines, and text processing are
common in interviews and real apps.

Common Q&A:
- RegExp(r'pattern') — raw string avoids escaping backslashes.
- hasMatch(str) → true/false (does entire string match? with ^...$).
- firstMatch(str) → Match? with group(0), group(1), ...
- allMatches(str) → iterable of all occurrences.
- Common patterns: r'^\d+$' (digits), r'^[a-zA-Z]+$' (letters).
- Prefer hasMatch for validation; firstMatch when extracting groups.
*/

void main() {
  // --- Basic match ---
  final emailPattern = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  const validEmail = 'user@example.com';
  const invalidEmail = 'not-an-email';

  print('Valid email? ${emailPattern.hasMatch(validEmail)}');
  print('Invalid email? ${emailPattern.hasMatch(invalidEmail)}');

  // --- Extracting groups ---
  final datePattern = RegExp(r'(\d{4})-(\d{2})-(\d{2})');
  const dateStr = 'Event on 2026-07-20 confirmed';

  final match = datePattern.firstMatch(dateStr);
  if (match != null) {
    print('\nFull match: ${match.group(0)}');
    print('Year:  ${match.group(1)}');
    print('Month: ${match.group(2)}');
    print('Day:   ${match.group(3)}');
  }

  // --- allMatches ---
  final wordPattern = RegExp(r'\b\w+\b');
  const sentence = 'Dart is fast and productive';
  final words = wordPattern.allMatches(sentence).map((m) => m.group(0)).toList();
  print('\nWords found: $words');

  // --- Replace ---
  final digitsOnly = RegExp(r'\D');
  const phone = '987-654-3210';
  print('\nDigits only: ${phone.replaceAll(digitsOnly, '')}');
}
