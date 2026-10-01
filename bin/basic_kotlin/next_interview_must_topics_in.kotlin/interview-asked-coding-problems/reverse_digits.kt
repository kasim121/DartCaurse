/*
HOW TO RUN: kotlinc -script reverse_digits.kt
*/
fun reverseDigits(n: Int): Int {
    var x = n
    var r = 0
    while (x != 0) {
        r = r * 10 + x % 10
        x /= 10
    }
    return r
}

fun main() {
    println(reverseDigits(1234))
}

