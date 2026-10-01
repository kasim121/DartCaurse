/*
==========================================================
HOW TO RUN
  ./run 01_var_val_const.kt
==========================================================
SPEAKING ANSWER

WHAT IS VAR
var means a variable can be assigned again.
We use var when the value must change.

WHAT IS VAL
val means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it,
we cannot change it.

WHAT IS CONST VAL
const val means a variable can be assigned only once.
Its value is decided at compile time, and it must live
inside an object or at file top level in a real .kt file.

DIFFERENCE
The main difference is that var can change, val is assigned
only once at runtime, and const val is fixed at compile time.
==========================================================
*/

object App {
    const val APP = "eHRMS"
}

fun main() {
    var name = "Kasim"
    name = "Ali"
    println(name)

    val city = "Pune"
    /* city = "Mumbai" */
    println(city)

    println(App.APP)
}
