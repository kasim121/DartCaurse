/*
==========================================================
HOW TO RUN
  ./run 01_if_when.kt
==========================================================
SPEAKING ANSWER

WHAT IS IF
if is a condition. In Kotlin, if is an expression,
so it can return a value.

WHAT IS WHEN
when is Kotlin's switch.
It can match a value, a range, or a type,
and it can also return a value.

DIFFERENCE
if is for true or false.
when is for many cases in one place.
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
