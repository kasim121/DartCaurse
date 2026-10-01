/*
HOW TO RUN: kotlinc -script sum_of_digits.kt
*/
fun sumDigits(n: Int): Int {
    var x = n
    var s = 0
    while (x != 0) {
        s += x % 10
        x /= 10
    }
    return s
}

fun main() {
    println(sumDigits(1234))
}

