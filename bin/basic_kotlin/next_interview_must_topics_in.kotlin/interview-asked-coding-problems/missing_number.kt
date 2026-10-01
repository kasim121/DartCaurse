/*
HOW TO RUN: kotlinc -script missing_number.kt
*/
fun missing(nums: List<Int>): Int {
    val n = nums.size
    val expected = n * (n + 1) / 2
    return expected - nums.sum()
}

fun main() {
    println(missing(listOf(3, 0, 1)))
}

