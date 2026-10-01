/*
==========================================================
HOW TO RUN
  ./run 01_inheritance_interface.kt
==========================================================
SPEAKING ANSWER

WHAT IS INHERITANCE
Inheritance means a child class gets behavior from a parent.
In Kotlin the parent must be open, and we override in the child.

WHAT IS AN INTERFACE
An interface is a contract. A class must implement its functions.

WHAT IS OBJECT
object is a singleton. There is only one instance.

WHAT IS COMPANION OBJECT
companion object holds members we call on the class name,
like static in other languages.

Interview:
"open class is parent. interface is the contract.
object is one shared instance."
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
