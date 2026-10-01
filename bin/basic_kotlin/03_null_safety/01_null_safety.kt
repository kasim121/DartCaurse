/*
==========================================================
HOW TO RUN
  ./run 01_null_safety.kt
==========================================================
String cannot be null.
String? can be String or null.
?:  default
?.  call if not null
!!  I am sure it is not null
?.let { } run only if not null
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

