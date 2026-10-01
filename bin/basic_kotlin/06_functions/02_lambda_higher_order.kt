/*
==========================================================
HOW TO RUN
  ./run 02_lambda_higher_order.kt
==========================================================
SPEAKING ANSWER

WHAT IS A LAMBDA
A lambda is a function as a value.
We can store it in a variable and pass it to another function.

WHAT IS A HIGHER-ORDER FUNCTION
A higher-order function takes a function as a parameter
or returns a function.

Interview:
"map { it * 2 } is a lambda. The function that takes it
is a higher-order function."
==========================================================
*/

fun operate(a: Int, b: Int, op: (Int, Int) -> Int): Int = op(a, b)

fun main() {
    val add = { x: Int, y: Int -> x + y }
    println(add(2, 3))
    println(operate(2, 3) { x, y -> x * y })
    println(listOf(1, 2, 3).map { it * 2 })
}
