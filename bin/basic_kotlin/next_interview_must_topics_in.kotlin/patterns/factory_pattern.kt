/*
==========================================================
HOW TO RUN
  kotlinc -script factory_pattern.kt
==========================================================
Factory: a method decides which class to create.
Caller does not use new ConcreteClass everywhere.
==========================================================
*/

interface Engine {
    fun name(): String
}

class PetrolEngine : Engine {
    override fun name() = "petrol"
}

class ElectricEngine : Engine {
    override fun name() = "electric"
}

fun engineOf(type: String): Engine =

fun main() {
    if (type == "electric") ElectricEngine() else PetrolEngine()

    println(engineOf("petrol").name())
    println(engineOf("electric").name())
}

