/*
==========================================================
HOW TO RUN
  ./run 01_functions.kt
==========================================================
SPEAKING ANSWER

WHAT IS A FUNCTION
A function is a named block of code that we can call.

Kotlin functions can have default arguments,
named arguments, and vararg for many values.
If a function has no useful return, it returns Unit.
==========================================================
*/

fun add(a: Int, b: Int = 1): Int = a + b

fun sum(vararg nums: Int): Int {
    var s = 0
    for (n in nums) s += n
    return s
}

fun main() {
    println(add(2, 3))
    println(add(a = 5))
    println(sum(1, 2, 3))
}
