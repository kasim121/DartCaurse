/*
==========================================================
HOW TO RUN
  kotlinc -script coroutine.kt
==========================================================
WHAT IS A COROUTINE
Kotlin does not use Dart Future.
A coroutine is light work that can pause with suspend
and resume later, without blocking the UI thread.

In Android I write:
  viewModelScope.launch {
      delay(300)
      sendOtp()
  }

This script uses a Thread because kotlinx.coroutines
is not on the default script classpath.
==========================================================
*/

import kotlin.concurrent.thread

fun main() {
    println("1) Login tapped")
    val job = thread {
    Thread.sleep(300)
    println("3) OTP sent")
    }
    println("2) UI still free")
    job.join()
}

