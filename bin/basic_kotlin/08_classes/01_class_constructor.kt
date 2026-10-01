/*
==========================================================
HOW TO RUN
  ./run 01_class_constructor.kt
==========================================================
Primary constructor is in the class line.
init runs when the object is created.
==========================================================
*/

class User(val name: String, var age: Int) {
    init {
        println("created $name")
    }
}

fun main() {
    val u = User("Kasim", 30)
    println("${u.name} ${u.age}")
    u.age = 31
    println(u.age)
}

