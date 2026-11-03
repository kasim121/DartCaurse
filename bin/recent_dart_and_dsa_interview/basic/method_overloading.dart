/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Method overloading means same method name with different parameter lists.
Some languages like Java support it directly.

But Dart does not support true method overloading.
I cannot write two methods with same name and different params in one class.

So how do I solve same need in Dart?
I use optional positional parameters, named parameters, default values,
or I use different method names when needed.

This is a common interview trap question.
If I only say "Dart has overloading", that is wrong.
Correct deep answer is: Dart does not have classic overloading,
and I explain alternative parameter techniques with example."
==========================================================
*/

void show(String name, [int? age]) {
  if (age == null) {
    print(name);
  } else {
    print('$name, $age');
  }
}

void main() {
  // input: one or two values
  show('Kasim'); // output: Kasim
  show('Kasim', 29); // output: Kasim, 29
}
