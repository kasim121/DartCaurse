/*
==========================================================
HOW TO RUN
  kotlinc -script thread.kt
==========================================================
WHAT IS THREAD
Kotlin does not have Dart Isolate.
A Thread is a separate line of work on the JVM.
In Android, heavy CPU work can go on Dispatchers.Default.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    println("main: ${Thread.currentThread().name}")
    thread {
    println("worker: ${Thread.currentThread().name}")
    }.join()
}

