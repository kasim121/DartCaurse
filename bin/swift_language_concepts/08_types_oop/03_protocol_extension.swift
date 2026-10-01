/*
==========================================================
HOW TO RUN
  swift 03_protocol_extension.swift
==========================================================
SPEAKING ANSWER

WHAT IS A PROTOCOL
A protocol is a contract.
A type that adopts it must implement its methods.

WHAT IS AN EXTENSION
An extension adds methods or properties
to an existing type without changing its original code.

Interview:
"protocol is the contract. extension adds extra behavior,
like firstLetter on String."
==========================================================
*/

protocol Engine {
    func start()
}

class Petrol: Engine {
    func start() { print("petrol") }
}

extension String {
    var firstLetter: Character? { first }
}

func main() {
    let e: Engine = Petrol()
    e.start()
    print("Kasim".firstLetter!)
}

main()
