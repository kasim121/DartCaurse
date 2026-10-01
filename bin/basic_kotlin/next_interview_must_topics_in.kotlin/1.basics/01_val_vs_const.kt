/*
==========================================================
HOW TO RUN
  ./run 01_val_vs_const.kt
==========================================================
WHAT IS VAL
val means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it,
we cannot change it.

WHAT IS CONST VAL
const val means a variable can be assigned only once.
Its value is decided at compile time, but after assigning it,
we cannot change it.

DIFFERENCE
val is decided at runtime and assigned only once.
const val is fixed at compile time.
If the value comes when the app runs, I use val.
If it is already fixed, I use const val.
==========================================================
*/

object App {
    const val fixedPi = 3.14
    /* const val today = System.currentTimeMillis() */
}

fun main() {
    /* WITHOUT VAL — can change */
    var name = "Kasim"
    name = "Ali"
    println(name)

    /* WITH VAL — cannot change */
    val city = "Pune"
    /* city = "Mumbai" */
    println(city)

    /* WITHOUT CONST VAL — can change */
    var pi = 3.14
    pi = 3.15
    println(pi)

    /* WITH CONST VAL */
    /* App.fixedPi = 3.15 */
    println(App.fixedPi)

    val now = System.currentTimeMillis()
    println(now)
}

