/*
==========================================================
HOW TO RUN
  ./run 01_if_when.kt
==========================================================
if is an expression. It can return a value.
when is Kotlin switch. It can return a value.
==========================================================
*/

fun main() {
    val n = 7
    val kind = if (n % 2 == 0) "even" else "odd"
    println(kind)

    val label = when (n) {
        0 -> "zero"
        in 1..9 -> "small"
        else -> "big"
    }
    println(label)
}

