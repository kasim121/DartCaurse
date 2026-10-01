/*
==========================================================
HOW TO RUN
  kotlinc -script 2.abstraction.kt
==========================================================
Abstraction: hide internal details, show only what is needed.
SHOWING ESSENTIAL: start()
HIDING IMPLEMENTATION: checkFuel() and startEngine()
==========================================================
*/

interface Car {
    fun start()
}

class Honda : Car {
    override fun start() {
        checkFuel()
        startEngine()
        println("Car started")
    }
    private fun checkFuel() = println("Fuel checked")
    private fun startEngine() = println("Engine started")
}

fun main() {
    val car: Car = Honda()
    car.start()
    /* car.checkFuel() */
}

