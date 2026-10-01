/*
==========================================================
HOW TO RUN
  kotlinc -script 02_var_vs_any.kt
==========================================================
WHAT IS VAR
var means Kotlin infers the type from the first value.
After that, the type is fixed. We can change the value,
but not the type.

WHAT IS ANY
Any is the root type. A variable of type Any can hold
different types. Type is checked at runtime.
Use Any only when the type is really unknown.
==========================================================
*/

/* count = "ten" */

fun main() {
    var count = 10
    println("var count = $count (${count::class.simpleName})")

    var message = "Hello"
    println("var message = $message")

    var value: Any = 42
    println("Any value = $value")
    value = "Forty-two"
    println("Any value = $value")
    value = true
    println("Any value = $value")
}

