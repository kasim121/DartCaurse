/*
==========================================================
HOW TO RUN
  ./run 03_any_unit.kt
==========================================================
SPEAKING ANSWER

WHAT IS ANY
Any is the root type in Kotlin.
A variable of type Any can hold any object.
The real type is checked at runtime.

WHAT IS UNIT
Unit means the function does not return a useful value.
It is like void in Dart.

WHAT IS NOTHING
Nothing means the function never returns, for example throw.
==========================================================
*/

fun greet(): Unit {
    println("hi")
}

fun main() {
    var value: Any = 10
    println(value)
    value = "Kasim"
    println(value)
    greet()
}
