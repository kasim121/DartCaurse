/*
HOW TO RUN: swift factory_pattern.swift
Factory decides which class to create.
*/
protocol Engine { func name() -> String }
class PetrolEngine: Engine { func name() -> String { "petrol" } }
class ElectricEngine: Engine { func name() -> String { "electric" } }
func engineOf(_ type: String) -> Engine {
    type == "electric" ? ElectricEngine() : PetrolEngine()
}

func main() {
    print(engineOf("petrol").name())
    print(engineOf("electric").name())
}

main()
