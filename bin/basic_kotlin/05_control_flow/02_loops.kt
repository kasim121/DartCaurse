/*
==========================================================
HOW TO RUN
  ./run 02_loops.kt
==========================================================
SPEAKING ANSWER

WHAT IS A LOOP
A loop repeats code.

for      = repeat for a range or a list
while    = repeat while the condition is true
do-while = run once, then repeat while true

break stops the loop.
continue skips the current round and goes to the next.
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
