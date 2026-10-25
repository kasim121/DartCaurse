// Abstraction
// Abstraction exposes required behavior while hiding implementation details.
// An abstract class cannot be instantiated directly.
abstract class PaymentMethod {
  void pay(double amount); // Abstract method
  void receipt(double amount) => print('Receipt for ₹$amount'); // Concrete
}
class UpiPayment extends PaymentMethod {
  @override
  void pay(double amount) => print('Paid ₹$amount by UPI');
}
void main() {
  final PaymentMethod payment = UpiPayment();
  payment.pay(500);
  payment.receipt(500);
}
