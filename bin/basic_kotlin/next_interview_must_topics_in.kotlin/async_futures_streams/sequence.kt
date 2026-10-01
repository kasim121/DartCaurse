/*
==========================================================
HOW TO RUN
  kotlinc -script sequence.kt
==========================================================
WHAT IS SEQUENCE
Kotlin Sequence gives values one by one, lazily.
In Android many events over time is Flow.
This file uses Sequence from Kotlin stdlib.
==========================================================
*/

fun main() {
    val numbers = sequence {
    yield(1)
    yield(2)
    yield(3)
    }
    for (n in numbers) {
    println("value $n")
    }
}

