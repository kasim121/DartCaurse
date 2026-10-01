/*
HOW TO RUN: kotlinc -script two_sum.kt
Return two indices whose values add to target.
*/
fun twoSum(nums: List<Int>, target: Int): List<Int> {
    val seen = mutableMapOf<Int, Int>()
    for ((i, n) in nums.withIndex()) {
        val need = target - n
        if (seen.containsKey(need)) return listOf(seen[need]!!, i)
        seen[n] = i
    }
    return emptyList()
}

fun main() {
    println(twoSum(listOf(2, 7, 11, 15), 9))
}

