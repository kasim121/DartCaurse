/*
==========================================================
HOW TO RUN
  ./run 01_thread_intro.kt
==========================================================
Kotlin coroutine is the real Android way:
  viewModelScope.launch { delay(300) }
This script uses Thread because kotlinx is not in a plain script.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    println("1 main")
    thread {
        Thread.sleep(200)
        println("3 worker")
    }.join()
    println("2 after join")
}

