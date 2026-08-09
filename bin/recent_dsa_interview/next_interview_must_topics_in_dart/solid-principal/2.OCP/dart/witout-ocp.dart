/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without OCP, payment processor has if-else for CreditCard, PayPal, and more.

When new payment type comes, I must open this old class and modify it again.
Every new feature touches same file.
That increases chance of regression.

I explain this as rigid design: closed for extension in practical sense,
because extension always needs modification."
==========================================================
*/

/*
Software entities (classes, modules, functions, etc.) should be open for extension but closed for modification.

Explanation:
Open for extension: You should be able to add new functionality to a class without changing its existing code.
Closed for modification: The existing code should not be modified when you add new functionality.
This principle is achieved by using abstraction (like interfaces or abstract classes) and polymorphism.

Real-World Scenario
Let's consider an example of a payment system where different types of payments (like Credit Card, PayPal, and Bank Transfer) need to be processed.

Without OCP (Violating OCP)
In this approach, we have a single PaymentProcessor class that handles all payment types. If a new payment method needs to be added, the class has to be modified.

*/
class PaymentProcessor {
  void processPayment(String paymentType) {
    if (paymentType == "CreditCard") {
      print("Processing Credit Card payment...");
    } else if (paymentType == "PayPal") {
      print("Processing PayPal payment...");
    } else if (paymentType == "BankTransfer") {
      print("Processing Bank Transfer payment...");
    } else {
      throw Exception("Unsupported payment type!");
    }
  }
}

void main() {
  PaymentProcessor paymentProcessor = PaymentProcessor();

  paymentProcessor
      .processPayment("CreditCard"); // Processing Credit Card payment
  paymentProcessor.processPayment("PayPal"); // Processing PayPal payment
}
