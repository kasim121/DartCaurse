/*
==========================================================
HOW TO RUN
  swift practice_with_setter_di.swift
==========================================================
Setter DI: set engine after creating Car.
==========================================================
*/

protocol Engine {
    func startEngine()
}

class PetrolEngine: Engine {
    func startEngine() { print("Start Petrol Engine") }
}

class DieselEngine: Engine {
    func startEngine() { print("Start Diesel Engine") }
}

class CarWithSetterDI {
    var engine: Engine?
    func startEngine() { engine?.startEngine() }
}

func main() {
    let car = CarWithSetterDI()
    car.engine = PetrolEngine()
    car.startEngine()
    car.engine = DieselEngine()
    car.startEngine()
}

main()
