/*
HOW TO RUN: kotlinc -script palindrom_check.kt
*/
fun isPalindrome(s: String) = s == s.reversed()

fun main() {
    println(isPalindrome("level"))
    println(isPalindrome("kotlin"))
}

