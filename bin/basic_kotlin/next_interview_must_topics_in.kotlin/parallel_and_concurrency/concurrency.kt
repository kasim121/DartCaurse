/*
==========================================================
HOW TO RUN
  kotlinc -script concurrency.kt
==========================================================
Concurrency: many tasks in progress, switching over time.
Not always true parallel CPU work.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    println("Login tapped")
    val a = thread { Thread.sleep(200); println("API done") }
    val b = thread { println("Loader showing") }
    a.join()
    b.join()
}

