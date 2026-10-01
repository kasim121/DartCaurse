/*
==========================================================
HOW TO RUN
  ./run 01_generics.kt
==========================================================
SPEAKING ANSWER

WHAT ARE GENERICS
Generics mean one function or class works for many types.

Box<T> can hold String or Int.
fun <T> first(items: List<T>) works for any list type.

Interview:
"Generics avoid rewriting the same code for each type,
and they keep type safety."
==========================================================
*/

fun <T> first(items: List<T>): T = items[0]

class Box<T>(val value: T)

fun main() {
    println(first(listOf(10, 20)))
    println(first(listOf("a", "b")))
    println(Box("Kasim").value)
}
