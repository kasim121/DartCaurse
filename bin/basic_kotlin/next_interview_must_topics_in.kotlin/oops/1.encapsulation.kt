/*
==========================================================
HOW TO RUN
  kotlinc -script 1.encapsulation.kt
==========================================================
Encapsulation: bind data and methods together,
and hide data from direct access.
==========================================================
*/

class BankAccount(private var balance: Double) {
    fun getBalance() = balance
    fun deposit(amount: Double) {
        if (amount > 0) balance += amount
    }
    fun withdraw(amount: Double) {
        if (amount > 0 && amount <= balance) balance -= amount
    }
}

fun main() {
    val account = BankAccount(1000.0)
    println("Balance : ${account.getBalance()}")
    account.deposit(500.0)
    println("After deposit : ${account.getBalance()}")
    account.withdraw(200.0)
    println("After withdraw : ${account.getBalance()}")
    account.withdraw(5000.0)
    println("After invalid withdraw : ${account.getBalance()}")
}

