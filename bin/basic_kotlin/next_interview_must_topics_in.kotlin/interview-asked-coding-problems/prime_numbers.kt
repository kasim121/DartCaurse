/*
HOW TO RUN: kotlinc -script prime_numbers.kt
*/
fun isPrime(n: Int): Boolean {
    if (n < 2) return false
    var i = 2
    while (i * i <= n) {
        if (n % i == 0) return false
        i++
    }
    return true
}

fun main() {
    println((2..20).filter { isPrime(it) })
}

