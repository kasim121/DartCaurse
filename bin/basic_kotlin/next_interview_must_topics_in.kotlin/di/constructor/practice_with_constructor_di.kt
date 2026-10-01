/*
==========================================================
HOW TO RUN
  kotlinc -script practice_with_constructor_di.kt
==========================================================
Constructor DI: pass the dependency when we create the object.
Car does not create Engine itself.
==========================================================
*/

interface Engine {
    fun startEngine()
}

class PetrolEngine : Engine {
    override fun startEngine() = println("start petrol engine")
}

class DieselEngine : Engine {
    override fun startEngine() = println("start diesel engine")
}

class ElectricEngine : Engine {
    override fun startEngine() = println("start electric engine")
}

class CarWithConstructorDI(private val engine: Engine) {
    fun startEngine() = engine.startEngine()
}

fun main() {
    CarWithConstructorDI(PetrolEngine()).startEngine()
    CarWithConstructorDI(DieselEngine()).startEngine()
    CarWithConstructorDI(ElectricEngine()).startEngine()
}

