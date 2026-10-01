/*
==========================================================
HOW TO RUN
  ./run 01_thread_intro.kt
==========================================================
SPEAKING ANSWER

WHAT IS A COROUTINE
A coroutine is Kotlin's way to do async work without
blocking the main thread.
On Android we write:
  viewModelScope.launch { delay(300) }

WHAT IS A THREAD
A thread is a worker. Thread.sleep pauses that worker.

This file uses Thread because kotlinx.coroutines
is not in a plain .kt file here.

Interview:
"In Android I use coroutines. launch starts work,
delay waits without blocking, and I collect the result."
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
