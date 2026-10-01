/*
==========================================================
HOW TO RUN
  ./run 02_loops.kt
==========================================================
for, while, do-while
break stops. continue skips one round.
==========================================================
*/

fun main() {
    for (i in 1..3) println("for $i")
    for (i in 3 downTo 1) println("down $i")

    var i = 1
    while (i <= 2) {
        println("while $i")
        i++
    }

    var j = 1
    do {
        println("do $j")
        j++
    } while (j <= 2)
}

