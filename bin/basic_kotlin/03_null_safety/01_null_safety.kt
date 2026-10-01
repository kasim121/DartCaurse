/*
==========================================================
HOW TO RUN
  ./run 01_null_safety.kt
==========================================================
SPEAKING ANSWER

WHAT IS NULL SAFETY
Null Safety helps us handle null values in Kotlin in a safe way.
With null safety, variables are non-nullable by default.
If I write String name, it cannot contain null.

If null is possible, I use String? name, which means
the variable can contain either a String or null.

?:  means use a default if it is null
?.  means call only if it is not null
!!  means I am sure it is not null
?.let { } means run this block only if it is not null
==========================================================
*/

fun main() {
    var name: String = "Kasim"
    println(name)

    var city: String? = null
    println(city ?: "empty")
    println(city?.length)

    city = "Pune"
    city?.let { println("city is $it") }
}
