/*
==========================================================
HOW TO RUN
  ./run 01_functions.kt
==========================================================
Named args, default args, vararg, Unit return.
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

