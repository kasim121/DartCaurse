/*
==========================================================
HOW TO RUN
  swift 2.abstraction.swift
==========================================================
Abstraction: show start(), hide checkFuel and startEngine.
==========================================================
*/

protocol Car {
    func start()
}

class Honda: Car {
    func start() {
        checkFuel()
        startEngine()
        print("Car started")
    }
    private func checkFuel() { print("Fuel checked") }
    private func startEngine() { print("Engine started") }
}

func main() {
    let car: Car = Honda()
    car.start()
}

main()
