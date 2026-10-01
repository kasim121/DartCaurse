/*
==========================================================
SPEAKING ANSWER

WHAT IS FINAL
final means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it,
we cannot change it.

WHAT IS CONST
const means a variable can be assigned only once.
Its value is decided at compile time.

DIFFERENCE
The main difference is that final is assigned only once
at runtime, and const is fixed at compile time.
If the value comes when the app runs, I use final.
If it is already fixed, I use const.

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
