/*


Dart does not support method overloading in the traditional sense, 
where you can define multiple methods with the same name but different parameter lists. In Dart, 
you can only define one method with a specific name and parameters in a class. 
This results in the error you encountered, as the method add is defined twice with the same name, causing a conflict.

*/

class Calculator {
  // Method with one parameter
  // int add(int a) {
  //   return a + 10;  // Adds 10 to the provided number
  // }

  // Method with two parameters (simulating overloading)
  int add(int a, int b, [int c = 10]) {
    return a + b; // Adds two numbers
  }
}

void main() {
  Calculator calc = Calculator();

  // Using the add method with one parameter
  print(calc.add(5)); // Output: 15

  // Using the add method with two parameters
  print(calc.add(5, 3)); // Output: 8
}

/*
class Calculator {
  // Method with optional named parameter (simulating overloading)
  int add(int a, {int b = 10}) {
    return a + b;  // Adds a and b, with b defaulting to 10 if not provided
  }
}

void main() {
  Calculator calc = Calculator();
  
  // Using the add method with one parameter (b defaults to 10)
  print(calc.add(5));  // Output: 15
  
  // Using the add method with two parameters
  print(calc.add(5, b: 3));  // Output: 8
}*/
