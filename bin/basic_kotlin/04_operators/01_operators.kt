/*
==========================================================
HOW TO RUN
  ./run 01_operators.kt
==========================================================
+ - * / %
== != < >
&& || !
in 1..5
is  type check
==========================================================
*/

fun main() {
    println(10 + 3)
    println(10 % 3)
    println(10 > 3)
    println(true && false)
    println(3 in 1..5)

    val x: Any = "hi"
    if (x is String) println(x.length)
}

