// Inheritance and super
// `extends` inherits implementation from one superclass. `super` accesses
// superclass constructors or methods.
class BankAccount {
  final String holder;
  BankAccount(this.holder);
  void showType() => print('General account for $holder');
}
class SavingsAccount extends BankAccount {
  final double interestRate;
  SavingsAccount(super.holder, this.interestRate);
  @override
  void showType() {
    super.showType();
    print('Savings account: $interestRate% interest');
  }
}
void main() => SavingsAccount('Kasim', 4.5).showType();
