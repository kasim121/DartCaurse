/*
HOW TO RUN: kotlinc -script swap_two_numbers_without_temp.kt
*/

fun main() {
    var a = 5
    var b = 9
    a = a + b
    b = a - b
    a = a - b
    println("a=$a b=$b")
}

