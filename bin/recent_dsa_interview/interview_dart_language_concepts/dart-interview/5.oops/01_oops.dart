/*
 * INTERVIEW: OOP — Encapsulation, Inheritance, Polymorphism, Abstraction
 *
 * Q: What are the four pillars of OOP?
 * A: Encapsulation (hide internal state), Inheritance (reuse via is-a),
 *    Polymorphism (same interface, different behavior), Abstraction
 *    (expose essentials, hide complexity).
 *
 * Q: How does Dart support encapsulation?
 * A: Private members start with _ (library-private). Public API via
 *    getters/setters. No true "private class" keyword — use _ prefix.
 *
 * Q: What is polymorphism in Dart?
 * A: A parent reference can hold a child object. Method calls resolve
 *    to the runtime type (virtual dispatch). @override in subclasses.
 *
 * Q: Abstraction in Dart?
 * A: abstract classes define contracts without full implementation.
 *    Callers depend on the abstract type, not concrete classes.
 */

void main() {
  // --- Encapsulation: private _balance, public deposit/withdraw ---
  final account = CurrentAccount('ACC-001');
  account.deposit(500);
  account.withdraw(120);
  print('Balance: ${account.balance}'); // via getter
  // account._balance = 999; // COMPILE ERROR — _balance is private

  // --- Inheritance: SavingsAccount IS-A BankAccount ---
  final savings = SavingsAccount('SAV-001', interestRate: 0.05);
  savings.deposit(1000);
  savings.applyInterest();
  print('Savings balance: ${savings.balance}');

  // --- Polymorphism: parent type, child behavior ---
  final List<BankAccount> accounts = [account, savings];
  for (final acct in accounts) {
    print('${acct.accountId} → ${acct.describe()}'); // runtime type decides
  }

  // --- Abstraction: depend on PaymentMethod, not concrete class ---
  void checkout(PaymentMethod method, double amount) {
    print('Paid \$${amount.toStringAsFixed(2)} via ${method.pay(amount)}');
  }

  checkout(CreditCardPayment(), 49.99);
  checkout(UPIPayment(), 19.50);
}

// Encapsulation + Abstraction base
abstract class BankAccount {
  BankAccount(this.accountId);

  final String accountId;
  double _balance = 0;

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) _balance += amount;
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) _balance -= amount;
  }

  String describe(); // abstract — subclasses must implement
}

class SavingsAccount extends BankAccount {
  SavingsAccount(super.accountId, {required this.interestRate});

  final double interestRate;

  void applyInterest() => _balance += _balance * interestRate;

  @override
  String describe() => 'Savings (\$${balance.toStringAsFixed(2)})';
}

class CurrentAccount extends BankAccount {
  CurrentAccount(super.accountId);

  @override
  String describe() => 'Current (\$${balance.toStringAsFixed(2)})';
}

// Abstraction via abstract class
abstract class PaymentMethod {
  String pay(double amount);
}

class CreditCardPayment implements PaymentMethod {
  @override
  String pay(double amount) => 'CreditCard charged';
}

class UPIPayment implements PaymentMethod {
  @override
  String pay(double amount) => 'UPI transfer done';
}
