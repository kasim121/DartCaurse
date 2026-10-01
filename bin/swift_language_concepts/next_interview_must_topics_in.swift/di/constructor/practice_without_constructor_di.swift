/*
==========================================================
HOW TO RUN
  swift practice_without_constructor_di.swift
==========================================================
NO DI: Car creates engines inside itself.
==========================================================
*/

protocol Engine {
    func startEngine()
}

class PetrolEngine: Engine {
    func startEngine() { print("start petrol engine") }
}

class DieselEngine: Engine {
    func startEngine() { print("start diesel engine") }
}

class CarWithoutConstructorDI {
    let pe: Engine = PetrolEngine()
    let de: Engine = DieselEngine()
    func startPetrol() { pe.startEngine() }
    func startDiesel() { de.startEngine() }
}

func main() {
    let car = CarWithoutConstructorDI()
    car.startPetrol()
    car.startDiesel()
}

main()
