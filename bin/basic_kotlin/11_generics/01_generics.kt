/*
==========================================================
HOW TO RUN
  ./run 01_generics.kt
==========================================================
Generics: one function / class works for many types.
==========================================================
*/

fun <T> first(items: List<T>): T = items[0]

class Box<T>(val value: T)

fun main() {
    println(first(listOf(10, 20)))
    println(first(listOf("a", "b")))
    println(Box("Kasim").value)
}

