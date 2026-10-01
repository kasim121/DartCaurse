/*
==========================================================
HOW TO RUN
  kotlinc -script 07_nullsafety.kt
==========================================================
Null Safety helps us handle null values in Kotlin in a safe way.
String cannot be null. String? can be String or null.
?  = nullable type
?: = default if null
?. = call only if not null
!! = I am sure it is not null
==========================================================
*/

/* name = null */

fun main() {
    var name: String = "Kasim"
    println(name)

    var city: String? = "Pune"
    city = null
    println(city ?: "empty")
    println(city?.length)
}

