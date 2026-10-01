/*
HOW TO RUN: kotlinc -script second_largest.kt
*/
fun secondLargest(nums: List<Int>): Int {
    val sorted = nums.distinct().sortedDescending()
    return sorted[1]
}

fun main() {
    println(secondLargest(listOf(10, 5, 20, 20, 8)))
}

