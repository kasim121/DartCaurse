/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without ISP, one fat interface contains print, scan, fax together.

Basic printer only needs print, but still must implement scan and fax.
Then I write empty methods or throw UnimplementedError.
That is forced dependency on methods I do not use.

So ISP violation creates noisy classes and fake implementations."
==========================================================
*/

/*
Interface Segregation Principle 
The Interface Segregation Principle (ISP) states that classes should not be forced to implement interfaces they do not use. 
In other words, an interface should be tailored to specific client needs, ensuring that classes depend only on the methods they require.


In this example, a single large interface (Printer) forces classes to implement methods they don't need.


*/
// Large interface
abstract class Printer {
  void printDocument(String content);
  void scanDocument(String content);
  void faxDocument(String content);
}

// Simple printer class
class BasicPrinter implements Printer {
  @override
  void printDocument(String content) {
    print("Printing: $content");
  }

  @override
  void scanDocument(String content) {
    // Not supported by BasicPrinter
    throw UnimplementedError("Scanning not supported");
  }

  @override
  void faxDocument(String content) {
    // Not supported by BasicPrinter
    throw UnimplementedError("Faxing not supported");
  }
}

void main() {
  Printer printer = BasicPrinter();
  printer.printDocument("Hello, World!");

  // These calls will throw errors
  // printer.scanDocument("Scan this");
  // printer.faxDocument("Fax this");
}

/*

Why this violates ISP:
The BasicPrinter class is forced to implement methods (scanDocument and faxDocument) it does not need.
This leads to unused code and potential runtime errors when unsupported methods are called.

*/