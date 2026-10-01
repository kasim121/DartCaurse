/*
==========================================================
HOW TO RUN
  swift 05_properties.swift
==========================================================
SPEAKING ANSWER

WHAT IS A STORED PROPERTY
A stored property holds a value, like balance.

WHAT IS A COMPUTED PROPERTY
A computed property does not store a value.
It gets (and can set) a value from other properties.

WHAT IS DIDSET
didSet runs after a stored property changes.

Interview:
"balance is stored. doubleBalance is computed.
didSet prints when balance changes."
==========================================================
*/

class Account {
    var balance: Double = 0 {
        didSet { print("now \(balance)") }
    }
    var doubleBalance: Double { balance * 2 }
}

func main() {
    let a = Account()
    a.balance = 100
    print(a.doubleBalance)
}

main()
