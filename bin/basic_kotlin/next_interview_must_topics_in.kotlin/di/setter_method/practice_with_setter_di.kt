/*
==========================================================
HOW TO RUN
  kotlinc -script practice_with_setter_di.kt
==========================================================
Setter DI: create the object first, then pass the dependency
using a setter / property.
==========================================================
*/

interface Engine {
    fun startEngine()
}

class PetrolEngine : Engine {
    override fun startEngine() = println("Start Petrol Engine")
}

class DieselEngine : Engine {
    override fun startEngine() = println("Start Diesel Engine")
}

class CarWithSetterDI {
    lateinit var engine: Engine
    fun startEngine() = engine.startEngine()
}

fun main() {
    val car = CarWithSetterDI()
    car.engine = PetrolEngine()
    car.startEngine()
    car.engine = DieselEngine()
    car.startEngine()
}

