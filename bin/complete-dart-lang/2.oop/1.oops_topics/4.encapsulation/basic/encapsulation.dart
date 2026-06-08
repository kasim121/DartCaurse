/*

Encapsulation:
Encapsulation is the process of wrapping data and methods into a single class and restricting direct access to the data.

It hides the internal state of an object and only exposes a controlled interface (getters and setters) 
to access or modify that state.
Encapsulation allows for data hiding.
Example: Think of a TV remote. 
You can't directly modify the internal components of the remote; you interact with it through buttons (methods), 
which in turn control the TV (internal data).
*/
/*
ENCAPSULATION IN DART

Encapsulation means wrapping data (variables) and methods
that operate on that data into a single unit (class),
while restricting direct access to the internal data.

It is achieved using:
1. Private variables (_variable)
2. Getters
3. Setters

Benefits:
- Data hiding
- Better security
- Controlled access to data
- Improved maintainability

Example:
*/

class Employee {
  // Private variable
  String _name = '';

  // Getter
  String get name => _name;

  // Setter
  set name(String value) {
    if (value.isNotEmpty) {
      _name = value;
    }
  }
}

void main() {
  Employee employee = Employee();

  employee.name = 'Kasim'; // Using setter

  print(employee.name); // Using getter
}

/*
INTERVIEW EXPLANATION:

Encapsulation is the process of binding data and methods
into a single class and restricting direct access to the data.

In Dart, encapsulation is achieved using private variables
(prefix '_') along with getters and setters to provide
controlled access to the data.
*/