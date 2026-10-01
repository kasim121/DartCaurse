/*
==========================================================
HOW TO RUN
  kotlinc -script event_loop.kt
==========================================================
Kotlin on JVM does not use Dart event loop.
Main thread runs first. Then other threads.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    println("1. Main start")
    thread {
    println("3. Background thread")
    }.join()
    println("2. Main continues after join")
}

