/*
==========================================================
HOW TO RUN
  ./run 03_extension_infix.kt
==========================================================
SPEAKING ANSWER

WHAT IS AN EXTENSION FUNCTION
An extension function adds a function to an existing type
without changing that type's original code.

WHAT IS INFIX
infix lets us write a function like English:
2 add 3 instead of 2.add(3).

Interview:
"I use extension when I want extra behavior on String
or List without creating a new class."
==========================================================
*/

fun String.first(): Char = this[0]
infix fun Int.add(other: Int) = this + other

fun main() {
    println("Kasim".first())
    println(2 add 3)
}
