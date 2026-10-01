/*
==========================================================
HOW TO RUN
  ./run 01_var_val_const.kt
==========================================================
var  = can change
val  = assigned once, runtime OK
const val = compile time, inside object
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

