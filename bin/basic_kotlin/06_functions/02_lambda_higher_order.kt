/*
==========================================================
HOW TO RUN
  ./run 02_lambda_higher_order.kt
==========================================================
Lambda is a function as a value.
Higher-order function takes or returns a function.
==========================================================
*/

fun operate(a: Int, b: Int, op: (Int, Int) -> Int): Int = op(a, b)

fun main() {
    val add = { x: Int, y: Int -> x + y }
    println(add(2, 3))
    println(operate(2, 3) { x, y -> x * y })
    println(listOf(1, 2, 3).map { it * 2 })
}

