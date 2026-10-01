/*
==========================================================
HOW TO RUN
  kotlinc -script 0.di.kt
==========================================================
DI means providing a class its required objects from outside,
instead of creating them inside the class.
Do not create Engine inside Car. Give Engine to Car from outside.
We inject only the required OBJECT, not variables or methods.
==========================================================
*/

interface Engine {
    fun start()
}

class PetrolEngine : Engine {
    override fun start() = println("Petrol engine started")
}

class Car(private val engine: Engine) {
    fun start() = engine.start()
}

fun main() {
    val car = Car(PetrolEngine())
    car.start()
}

