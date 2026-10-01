/*
==========================================================
HOW TO RUN
  kotlinc -script apply_vs_spread.kt
==========================================================
apply { }  = many operations on the same object (like Dart ..)
+ / spread = copy items from one list into another (like Dart ...)
==========================================================
*/

class User {
    var name = ""
    var age = 0
    fun printUser() = println("Name: $name, Age: $age")
}

fun main() {
    User().apply {
    name = "Kasim"
    age = 30
    printUser()
    }

    val list1 = listOf(1, 2, 3)
    val list2 = listOf(4, 5, 6)
    val numbers = list1 + list2
    println(numbers)
}

