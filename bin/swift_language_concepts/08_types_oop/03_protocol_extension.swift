/*
==========================================================
HOW TO RUN
  swift 03_protocol_extension.swift
==========================================================
protocol = contract
extension = add methods to an existing type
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
