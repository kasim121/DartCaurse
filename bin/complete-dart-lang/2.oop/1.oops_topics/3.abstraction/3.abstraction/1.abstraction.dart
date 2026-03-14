/*
Abstraction

Purpose:
Abstraction is the process of hiding the implementation details
and showing only the essential features.

Rules:
1. Use an abstract class.
2. Abstract classes cannot be instantiated.
3. Abstract methods have no body.
4. Child classes must implement abstract methods.
*/

// Abstract class → exposes only the feature
abstract class Payment {
  void pay(); // essential feature (no implementation)
}

// Implementation details hidden inside child class
class CreditCardPayment extends Payment {
  @override
  void pay() {
    print("Processing credit card payment...");
  }
}

class UpiPayment extends Payment {
  @override
  void pay() {
    print("Processing UPI payment...");
  }
}

void main() {
  Payment p1 = CreditCardPayment();
  Payment p2 = UpiPayment();

  p1.pay();
  p2.pay();
}