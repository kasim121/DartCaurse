/*
==========================================================
HOW TO RUN
  swift practice_with_constructor_di.swift
==========================================================
Constructor DI: pass Engine in init.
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

class ElectricEngine: Engine {
    func startEngine() { print("start electric engine") }
}

class CarWithConstructorDI {
    let engine: Engine
    init(engine: Engine) { self.engine = engine }
    func startEngine() { engine.startEngine() }
}

func main() {
    CarWithConstructorDI(engine: PetrolEngine()).startEngine()
    CarWithConstructorDI(engine: DieselEngine()).startEngine()
    CarWithConstructorDI(engine: ElectricEngine()).startEngine()
}

main()
