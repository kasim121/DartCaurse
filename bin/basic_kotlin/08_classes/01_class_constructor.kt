/*
==========================================================
HOW TO RUN
  ./run 01_class_constructor.kt
==========================================================
SPEAKING ANSWER

WHAT IS A CLASS
A class is a blueprint. From it we create objects.

WHAT IS A PRIMARY CONSTRUCTOR
The primary constructor is written in the class line.
val name is a property we can read.
var age is a property we can change.

WHAT IS INIT
init runs when the object is created.

Interview:
"class User(val name: String, var age: Int) creates
a User object with name and age."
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
