/*
==========================================================
HOW TO RUN
  kotlinc -script data_class.kt
==========================================================
WHAT IS DATA CLASS
data class holds data.
Kotlin generates equals, toString, copy.
==========================================================
*/

data class User(val name: String, val age: Int)

fun main() {
    val u = User("Kasim", 30)
    println(u)
    println(u.copy(age = 31))
}

