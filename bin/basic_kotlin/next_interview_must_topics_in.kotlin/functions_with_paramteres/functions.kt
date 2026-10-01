/*
==========================================================
HOW TO RUN
  kotlinc -script functions.kt
==========================================================
Named function, arrow function, lambda, higher-order.
A function is a value. We can pass it as a parameter.
==========================================================
*/

fun add(a: Int, b: Int): Int = a + b
fun operate(a: Int, b: Int, op: (Int, Int) -> Int) = op(a, b)

fun main() {
    val addArrow = { a: Int, b: Int -> a + b }

    println(add(2, 3))
    println(addArrow(2, 3))
    println(operate(2, 3) { x, y -> x * y })
}

