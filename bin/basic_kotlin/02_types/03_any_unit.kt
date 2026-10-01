/*
==========================================================
HOW TO RUN
  ./run 03_any_unit.kt
==========================================================
Any  = root type, can hold any object
Unit = no useful return (like Dart void)
Nothing = a function never returns (throw)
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

