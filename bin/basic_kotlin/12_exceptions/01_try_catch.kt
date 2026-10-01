/*
==========================================================
HOW TO RUN
  ./run 01_try_catch.kt
==========================================================
try / catch / finally
throw stops with an error.
==========================================================
*/

fun main() {
    try {
        val n = "abc".toInt()
        println(n)
    } catch (e: NumberFormatException) {
        println("not a number")
    } finally {
        println("always")
    }
}

