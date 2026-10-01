/*
==========================================================
HOW TO RUN
  kotlinc -script 1.single_responsibility.kt
==========================================================
A class should have only one reason to change.
==========================================================
*/

class InvoicePrinter {
    fun printInvoice(amount: Int) = println("Print invoice: $amount")
}

class InvoiceSaver {
    fun saveInvoice(amount: Int) = println("Save invoice: $amount")
}

fun main() {
    InvoicePrinter().printInvoice(100)
    InvoiceSaver().saveInvoice(100)
}

