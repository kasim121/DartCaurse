// ===============================================================
// 🔹 1. ENCAPSULATION
// ===============================================================
//
// Definition:
//   Binding data and methods together in a class,
//   and hiding the data from direct access.
//
// Easy meaning:
//   Data stays inside the class.
//   Outside code can change it only through methods.
//
// Why:
//   Protects data. Stops invalid values (balance = -5000).
//
// Dart:
//   _balance is private.
//   get balance / deposit() / withdraw() are the safe door.
//
// Interview:
//   "Encapsulation means data is private.
//    I expose only allowed operations."
//
// ===============================================================

void main() {
  final account = BankAccount(1000);

  print("Balance : ${account.balance}");

  account.deposit(500);
  print("After deposit : ${account.balance}");

  account.withdraw(200);
  print("After withdraw : ${account.balance}");

  account.withdraw(5000);
  print("After invalid withdraw : ${account.balance}");
}

class BankAccount {
  double _balance;

  BankAccount(this._balance);

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
    }
  }
}
