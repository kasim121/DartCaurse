/*
==========================================================
HOW TO RUN
  kotlinc -script 04_unicode.kt
==========================================================
A Unicode code point is the unique number of a character.
We use it when we work with ₹, अ, or emoji, not only A-Z.
==========================================================
*/

fun main() {
    val text = "A₹अ😀"
    for (ch in text) {
    println("$ch = ${ch.code}")
    }
}

