/*
==========================================================
HOW TO RUN
  ./run 01_inheritance_interface.kt
==========================================================
open class can be parent.
interface is a contract.
object is a singleton.
companion object = static-like members.
==========================================================
*/

open class Animal {
    open fun speak() = println("animal")
}

class Dog : Animal() {
    override fun speak() = println("bark")
}

interface Engine {
    fun start()
}

class Petrol : Engine {
    override fun start() = println("petrol")
}

object AppConfig {
    val name = "eHRMS"
}

class MathUtil {
    companion object {
        fun square(n: Int) = n * n
    }
}

fun main() {
    Dog().speak()
    Petrol().start()
    println(AppConfig.name)
    println(MathUtil.square(4))
}

