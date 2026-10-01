/*
HOW TO RUN: kotlinc -script contains_duplicates.kt
*/
fun hasDuplicate(nums: List<Int>) = nums.size != nums.toSet().size

fun main() {
    println(hasDuplicate(listOf(1, 2, 3, 1)))
    println(hasDuplicate(listOf(1, 2, 3)))
}

