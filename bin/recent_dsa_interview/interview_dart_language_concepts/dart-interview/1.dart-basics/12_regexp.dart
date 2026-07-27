/*
===============================================================================
                     RegExp (Regular Expressions) - Dart
===============================================================================

Definition:
RegExp (Regular Expression) is a pattern used to search, validate,
extract, or replace text inside a string.

Real-world Use Cases:
• Email Validation
• Phone Number Validation
• Password Validation
• Extract Dates/IDs
• Search Text
• Replace Characters

Syntax:
final regex = RegExp(r'pattern');

Why r'' (Raw String)?
- Treats '\' as a literal character.
- Makes regex easier to read.

Most Used Methods:
===============================================================================
Common RegExp Methods
===============================================================================

Method         | Purpose         | Use Case                     | Input                  | Output
---------------|-----------------|------------------------------|------------------------|----------------
hasMatch()     | Validate        | Email, Phone, Password       | flutter@gmail.com      | true
               |                 |                              | fluttergmail.com       | false

firstMatch()   | Extract One     | Date, Order ID, User ID      | Order ID: 12345        | group(0): Order ID: 12345
               |                 |                              |                        | group(1): 12345

allMatches()   | Extract All     | Words, Emails, Hashtags      | Flutter Dart Java      | Flutter, Dart, Java

replaceAll()   | Replace/Clean   | Phone, Special Characters    | 987-654-3210          | 9876543210

===============================================================================
Memory Trick
===============================================================================

Validate      → hasMatch()
Extract One   → firstMatch()
Extract All   → allMatches()
Replace/Clean → replaceAll()

===============================================================================
*/

void main() {
  emailValidationExample();
  extractDateExample();
  findWordsExample();
  replaceExample();
}

///
/// Example 1 : Email Validation
///
void emailValidationExample() {
  print('\n========== Email Validation ==========');

  final emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  const email = 'flutter@gmail.com';

  if (emailRegex.hasMatch(email)) {
    print('Valid Email');
  } else {
    print('Invalid Email');
  }
}

/*
Interview Speaking:

I use hasMatch() when I only need to validate whether
the input follows a required format.

Returns:
true or false.
*/

///
/// Example 2 : Extract Date
///
void extractDateExample() {
  print('\n========== Extract Date ==========');

  final dateRegex = RegExp(r'(\d{4})-(\d{2})-(\d{2})');

  const text = 'Interview Date: 2026-07-27';

  final match = dateRegex.firstMatch(text);

  if (match != null) {
    print('Full Date : ${match.group(0)}');
    print('Year      : ${match.group(1)}');
    print('Month     : ${match.group(2)}');
    print('Day       : ${match.group(3)}');
  }
}

/*
Interview Speaking:

firstMatch() returns the first matching result.

group(0) -> Complete match

group(1), group(2)... -> Captured values.
*/

///
/// Example 3 : Find All Words
///
void findWordsExample() {
  print('\n========== Find All Words ==========');

  final wordRegex = RegExp(r'\b\w+\b');

  const sentence = 'Flutter is fast and productive';

  final matches = wordRegex.allMatches(sentence);

  for (final match in matches) {
    print(match.group(0));
  }
}

/*
Interview Speaking:

allMatches() returns every matching result
from the string.
*/

///
/// Example 4 : Replace Characters
///
void replaceExample() {
  print('\n========== Replace ==========');

  const phone = '987-654-3210';

  final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');

  print(digitsOnly);
}

/*
Interview Speaking:

replaceAll() replaces every matching character.

Example:

987-654-3210

becomes

9876543210
*/

///////////////////////////////////////////////////////////////////////////////

/*
Interview Questions

Q1. What is RegExp?

Ans:
RegExp is used to define a search pattern.
It is mainly used for validation, searching,
extracting and replacing text.

--------------------------------------------------

Q2. Why do we use r''?

Ans:
r'' creates a raw string, so backslashes do not
need to be escaped.

Example:

r'\d+'

instead of

'\\d+'

--------------------------------------------------

Q3. Difference between hasMatch() and firstMatch()?

hasMatch()
✔ Returns bool
✔ Used for validation

firstMatch()
✔ Returns Match object
✔ Used for extracting data

--------------------------------------------------

Q4. Difference between firstMatch() and allMatches()?

firstMatch()
✔ Returns only first occurrence

allMatches()
✔ Returns every occurrence

--------------------------------------------------

Q5. Common RegExp Patterns

^\d+$      -> Digits only

^[a-zA-Z]+$
            -> Letters only

\d         -> Digit

\D         -> Non-digit

\w         -> Word character

\s         -> White space

^          -> Start of string

$          -> End of string

+          -> One or more

*          -> Zero or more

?          -> Optional

()         -> Capture Group

===============================================================================

30-Second Interview Answer

"RegExp is used to define a search pattern for strings.
In Flutter, I mainly use it for validating emails,
phone numbers and passwords. I also use it to extract
data like dates using firstMatch(), find multiple
occurrences using allMatches(), and clean user input
using replaceAll()."

===============================================================================
*/