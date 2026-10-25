/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"In Dart, implements means I follow a contract and write my own implementation.

Dart does not have a separate interface keyword like some languages.
Any class or abstract class can act as interface.
When I write class A implements B, I must implement all members of B myself.
I do not inherit B's method body.

extends is different. extends means I inherit existing code and can reuse parent logic.
implements means only contract, no reuse of implementation.

When do I use implements?
When I want shared behavior contract but each class has own full logic,
like different repositories or services.

This difference between extends and implements is what interviewer wants in depth."
==========================================================
*/

abstract class Printer {
  void printData();
}

class ConsolePrinter implements Printer {
  @override
  void printData() {
    print('printed on console');
  }
}

void main() {
  Printer p = ConsolePrinter();
  // input: ConsolePrinter through Printer
  p.printData(); // output: printed on console
}
