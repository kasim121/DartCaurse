/*
==========================================================
HOW TO RUN
  kotlinc -script parallelism.kt
==========================================================
Parallelism: tasks can run at the same time on CPU cores.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    val t1 = thread { println("core work A") }
    val t2 = thread { println("core work B") }
    t1.join()
    t2.join()
}

