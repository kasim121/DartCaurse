/*
==========================================================
HOW TO RUN
  ./run 01_operators.kt
==========================================================
SPEAKING ANSWER

WHAT ARE OPERATORS
Operators are symbols that perform an operation on values.

Arithmetic : + - * / %
Comparison : == != < >
Logical    : && || !
Range      : in 1..5
Type check : is

Interview:
"in checks if a value is in a range.
is checks the type, and then Kotlin smart-casts it."
==========================================================
*/

fun main() {
    println(10 + 3)
    println(10 % 3)
    println(10 > 3)
    println(true && false)
    println(3 in 1..5)

    val x: Any = "hi"
    if (x is String) println(x.length)
}
