/*
==========================================================
HOW TO RUN
  swift 01_access.swift
==========================================================
private = this file / this type
internal = this module (default)
public = other modules
==========================================================
*/

class Bank {
    private var balance = 1000
    func show() { print(balance) }
}

func main() {
    Bank().show()
    /* Bank().balance */
}

main()
