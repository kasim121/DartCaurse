/*
==========================================================
HOW TO RUN
  kotlinc -script 3.inheritance.kt
==========================================================
Inheritance: child acquires parent properties and methods.
class Dog : Animal()
==========================================================
*/

open class Animal {
    fun eat() = println("Animal eats")
}

class Dog : Animal() {
    fun bark() = println("Dog barks")
}

class Cat : Animal() {
    fun meow() = println("Cat meows")
}

fun main() {
    val dog = Dog()
    dog.eat()
    dog.bark()
    val cat = Cat()
    cat.eat()
    cat.meow()
}

