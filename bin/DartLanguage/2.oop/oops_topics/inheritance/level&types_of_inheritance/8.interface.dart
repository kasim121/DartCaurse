/*
Yes, interfaces in Dart allow implementing multiple behaviors, 
which is conceptually similar to inheritance but without inheriting the class hierarchy.

7. Interfaces
Definition: Any class in Dart can be used as an interface. 
Another class can implement this interface by overriding its methods.
*/
class Printable {
  void printData() {
    print("Printing...");
  }
}

class Report implements Printable {
  @override
  void printData() {
    print("Printing Report...");
  }
}

void main() {
  Report report = Report();
  report.printData(); // Output: Printing Report...
}
