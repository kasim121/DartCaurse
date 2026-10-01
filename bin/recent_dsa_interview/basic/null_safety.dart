/*
==========================================================
SPEAKING ANSWER

WHAT IS NULL SAFETY
Null Safety helps us handle null values in Dart in a safe way.
With null safety, variables are non-nullable by default.
If I write String name, it cannot contain null.

If null is possible, I use String? name, which means
the variable can contain either a String or null.

??  means use a default if it is null
?.  means call only if it is not null
!   means I am sure it is not null
==========================================================
*/

String greeting(String? name) {
  final safeName = name ?? 'there';
  return 'Hello, $safeName!';
}

void main() {
  print(greeting('Asha'));
  print(greeting(null));

  String? city;
  print(city?.length);
  city = 'Pune';
  print(city!.length);
}
