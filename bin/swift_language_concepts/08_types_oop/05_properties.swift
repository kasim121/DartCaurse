/*
==========================================================
HOW TO RUN
  swift 05_properties.swift
==========================================================
stored property = holds a value
computed property = get (and set) from other values
didSet runs after change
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
