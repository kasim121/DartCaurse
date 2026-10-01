/*
HOW TO RUN: swift 1.single_responsibility.swift
A class should have only one reason to change.
*/
class InvoicePrinter {
    func printInvoice(_ amount: Int) { print("Print invoice: \(amount)") }
}
class InvoiceSaver {
    func saveInvoice(_ amount: Int) { print("Save invoice: \(amount)") }
}

func main() {
    InvoicePrinter().printInvoice(100)
    InvoiceSaver().saveInvoice(100)
}

main()
