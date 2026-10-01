/*
HOW TO RUN: kotlinc -script fibonacci_series.kt
*/
fun fib(n: Int): List<Int> {
    val out = mutableListOf(0, 1)
    while (out.size < n) out.add(out[out.lastIndex] + out[out.lastIndex - 1])
    return out.take(n)
}

fun main() {
    println(fib(8))
}

