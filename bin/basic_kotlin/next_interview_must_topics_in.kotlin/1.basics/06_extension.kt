/*
==========================================================
HOW TO RUN
  kotlinc -script 06_extension.kt
==========================================================
An extension adds new functions to an existing type
without changing the original type.
==========================================================
*/

fun String.isEmail(): Boolean = contains("@")
fun Int.square(): Int = this * this

fun main() {
    println("kasim@gmail.com".isEmail())
    println(10.square())
}

