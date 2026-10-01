/*
==========================================================
HOW TO RUN
  ./run 01_numbers.kt
==========================================================
SPEAKING ANSWER

WHAT ARE NUMBER TYPES
Kotlin has Int, Long, Double, Float, Byte, and Short
to store numbers.

Int is the default for whole numbers.
Double is the default for decimal numbers.
We add L for Long and f for Float.

Interview:
"I use Int for age, Double for price, and Long when
the number can be bigger than Int."
==========================================================
*/

fun main() {
    val age: Int = 25
    val big: Long = 9_000_000_000L
    val price: Double = 19.99
    val rate: Float = 1.5f
    val small: Byte = 10
    println("$age $big $price $rate $small")
}
