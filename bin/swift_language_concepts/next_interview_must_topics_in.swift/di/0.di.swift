/*
==========================================================
HOW TO RUN
  swift 0.di.swift
==========================================================
DI: pass required objects from outside.
Do not create Engine inside Car.
==========================================================
*/

protocol Engine {
    func start()
}

class PetrolEngine: Engine {
    func start() { print("Petrol engine started") }
}

class Car {
    let engine: Engine
    init(engine: Engine) { self.engine = engine }
    func start() { engine.start() }
}

func main() {
    let car = Car(engine: PetrolEngine())
    car.start()
}

main()
