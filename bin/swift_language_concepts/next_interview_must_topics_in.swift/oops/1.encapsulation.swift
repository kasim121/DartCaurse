/*
==========================================================
HOW TO RUN
  swift 1.encapsulation.swift
==========================================================
Encapsulation: hide data, expose methods.
==========================================================
*/

class BankAccount {
    private var balance: Double
    init(_ balance: Double) { self.balance = balance }
    func getBalance() -> Double { balance }
    func deposit(_ amount: Double) {
        if amount > 0 { balance += amount }
    }
    func withdraw(_ amount: Double) {
        if amount > 0 && amount <= balance { balance -= amount }
    }
}

func main() {
    let account = BankAccount(1000)
    print("Balance : \(account.getBalance())")
    account.deposit(500)
    print("After deposit : \(account.getBalance())")
    account.withdraw(200)
    print("After withdraw : \(account.getBalance())")
    account.withdraw(5000)
    print("After invalid withdraw : \(account.getBalance())")
}

main()
