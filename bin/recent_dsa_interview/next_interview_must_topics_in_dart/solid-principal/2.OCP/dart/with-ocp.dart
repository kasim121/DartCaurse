/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With OCP, I define abstract payment behavior.
Each payment type has own class.

When new payment comes, I add new class that follows same contract.
Old payment classes remain untouched.
Caller can work through abstraction.

This is open for extension and closed for modification.
I also mention this reduces merge conflicts and testing scope in team projects."
==========================================================
*/

/*
With OCP (Following OCP) (Open-Closed Principle)
In this approach, we use polymorphism to extend the functionality without modifying the existing code. 
Each payment type has its own class that implements a Payment interface.
*/

// Abstract class or Interface
abstract class Payment {
  void processPayment();
}

// Credit Card payment implementation
class CreditCardPayment implements Payment {
  @override
  void processPayment() {
    print("Processing Credit Card payment...");
  }
}

// PayPal payment implementation
class PayPalPayment implements Payment {
  @override
  void processPayment() {
    print("Processing PayPal payment...");
  }
}

// Bank Transfer payment implementation
class BankTransferPayment implements Payment {
  @override
  void processPayment() {
    print("Processing Bank Transfer payment...");
  }
}

// PaymentProcessor class depends on abstraction, not concrete classes
class PaymentProcessor {
  void processPayment(Payment payment) {
    payment.processPayment();
  }
}

void main() {
  // Creating payment processor
  PaymentProcessor paymentProcessor = PaymentProcessor();

  // Different payment methods
  Payment creditCardPayment = CreditCardPayment();
  Payment payPalPayment = PayPalPayment();
  Payment bankTransferPayment = BankTransferPayment();

  // Processing payments
  paymentProcessor
      .processPayment(creditCardPayment); // Processing Credit Card payment
  paymentProcessor.processPayment(payPalPayment); // Processing PayPal payment
  paymentProcessor
      .processPayment(bankTransferPayment); // Processing Bank Transfer payment
}
/*
Why this follows OCP:
Open for Extension: Adding a new payment method (e.g., Google Pay) involves creating a new class that implements the Payment interface. 
The PaymentProcessor class doesn't need to change.
Closed for Modification: The PaymentProcessor class doesn't change when new payment methods are introduced, 
making it stable and easier to maintain.
Advantages of OCP
Scalability: New functionality can be added with minimal changes to existing code.
Maintainability: Reduces the risk of introducing bugs into existing code when adding new features.
Testability: Each payment class can be tested independently.
Summary
Without OCP: The PaymentProcessor class handles all payment logic, requiring changes for every new payment method.
With OCP: New payment methods are added by creating new classes, adhering to the interface. Existing code remains untouched.
The Open-Closed Principle helps in building a flexible and extensible system where new features can be added with 
minimal disruption to the existing codebase.
*/