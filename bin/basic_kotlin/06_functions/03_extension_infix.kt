/*
==========================================================
HOW TO RUN
  ./run 03_extension_infix.kt
==========================================================
Extension adds a function to an existing type.
infix lets us write a add b.
==========================================================
*/

fun String.first(): Char = this[0]
infix fun Int.add(other: Int) = this + other

fun main() {
    println("Kasim".first())
    println(2 add 3)
}

