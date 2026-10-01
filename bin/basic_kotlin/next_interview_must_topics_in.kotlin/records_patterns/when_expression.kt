/*
==========================================================
HOW TO RUN
  kotlinc -script when_expression.kt
==========================================================
WHAT IS WHEN
when is Kotlin's matching expression.
Like switch, but it can return a value.
==========================================================
*/

fun label(n: Int) = when (n) {
    0 -> "zero"
    in 1..9 -> "small"
    else -> "big"
}

fun main() {
    println(label(0))
    println(label(5))
    println(label(20))
}

