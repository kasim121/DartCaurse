/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With ISP, I split large interface into smaller focused interfaces.

Printer, Scanner, Fax can be separate.
Class implements only what it needs.
No useless methods.

This keeps contracts clean and classes honest.
In Flutter/app architecture, small interfaces also make mocking and DI easier."
==========================================================
*/

/*
The Interface Segregation Principle (ISP) states that
 clients (widgets in Flutter) should not be forced to depend on methods they do not use.
 This principle promotes creating smaller, more specific interfaces instead of large, general-purpose ones.


 With ISP
To follow ISP, we break the Printer interface into smaller, more specific interfaces.
*/

// Small, specific interfaces
abstract class Printable {
  void printDocument(String content);
}

abstract class Scannable {
  void scanDocument(String content);
}

abstract class Faxable {
  void faxDocument(String content);
}

// BasicPrinter class only implements Printable
class BasicPrinter implements Printable {
  @override
  void printDocument(String content) {
    print("Printing: $content");
  }
}

// AdvancedPrinter class implements all required interfaces
class AdvancedPrinter implements Printable, Scannable, Faxable {
  @override
  void printDocument(String content) {
    print("Printing: $content");
  }

  @override
  void scanDocument(String content) {
    print("Scanning: $content");
  }

  @override
  void faxDocument(String content) {
    print("Faxing: $content");
  }
}

void main() {
  Printable printer = BasicPrinter();
  printer.printDocument("Hello, World!");

  // Advanced printer with additional functionality
  AdvancedPrinter advancedPrinter = AdvancedPrinter();
  advancedPrinter.printDocument("Advanced printing");
  advancedPrinter.scanDocument("Advanced scanning");
  advancedPrinter.faxDocument("Advanced faxing");
}
/*
Why this follows ISP:
Each interface (Printable, Scannable, and Faxable) is tailored to specific functionality.
BasicPrinter only implements the Printable interface, avoiding unnecessary methods.
AdvancedPrinter implements all required interfaces, as it supports all functionalities.




Key Benefits of Following ISP
Reduced Coupling: Classes depend only on the methods they need, making the system easier to understand and maintain.
Flexibility: Adding new functionalities or classes is easier without affecting existing ones.
Error Reduction: Eliminates runtime errors caused by unimplemented or unsupported methods.
By adhering to ISP, we ensure that classes remain focused and modular, improving overall code quality and maintainability.


*/