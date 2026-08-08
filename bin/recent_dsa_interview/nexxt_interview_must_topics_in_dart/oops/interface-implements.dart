/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"In Dart, every class can act like an interface.
implements means I must write all methods myself.
extends means I inherit parent code.

Use implements when I only want the contract,
not the parent implementation."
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
