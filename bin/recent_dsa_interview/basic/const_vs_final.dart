/*
==========================================================
SPEAKING ANSWER

WHAT IS FINAL
final means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it ,
we cannot change it.

WHAT IS CONST
const means a variable holds a compile-time constant value.
Its value must be known at compile time, and after assigning it, we cannot change it.


Flutter:
const widget means Flutter can reuse that widget
instead of rebuilding it every time.
==========================================================
*/

void main() {
  /* WITHOUT FINAL — can change */
  var name = 'Kasim';
  name = 'Ali';
  print(name);

  /* WITH FINAL — cannot change */
  final city = 'Pune';
  /* city = 'Mumbai'; */
  print(city);

  /* WITHOUT CONST — can change */
  var pi = 3.14;
  pi = 3.15;
  print(pi);

  /* WITH CONST — compile time only */
  const app = 'eHRMS';
  /* const now = DateTime.now(); */
  print(app);

  final capturedAt = DateTime.now();
  print(capturedAt);
}
