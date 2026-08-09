/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Open Closed Principle means software should be open for extension,
but closed for modification.

I should add new behavior by adding new code,
not by repeatedly editing old stable code.

In practice I use abstraction and polymorphism for this.
If I keep changing old if-else blocks for every new type,
I risk breaking tested logic.

So OCP protects old working code while still allowing growth."
==========================================================
*/

/*
Open/Closed Principle (OCP):
The Open/Closed Principle (OCP) is a fundamental principle in object-oriented programming that 
emphasizes extending functionality without modifying existing code.

Here's how we apply in our App:

Our app has a base widget PatientDetails that displays core patient information like name,
 ID, and date of birth. Traditionally, you might add logic for displaying additional details like
   diagnosis or medication history directly within this widget.

However, this approach violates OCP because adding new details requires modifying PatientDetails.
 This can become cumbersome and error-prone as the app grows.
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
