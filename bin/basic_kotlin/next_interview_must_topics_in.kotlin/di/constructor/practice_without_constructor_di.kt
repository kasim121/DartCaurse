/*
==========================================================
HOW TO RUN
  kotlinc -script practice_without_constructor_di.kt
==========================================================
NO DI: Car creates engines inside itself.
Hard to change. Hard to test.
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

class CarWithoutConstructorDI {
    private val pe: Engine = PetrolEngine()
    private val de: Engine = DieselEngine()
    fun startPetrol() = pe.startEngine()
    fun startDiesel() = de.startEngine()
}

fun main() {
    val car = CarWithoutConstructorDI()
    car.startPetrol()
    car.startDiesel()
}

