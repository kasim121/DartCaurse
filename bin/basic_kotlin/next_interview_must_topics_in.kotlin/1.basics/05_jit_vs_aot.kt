/*
==========================================================
HOW TO RUN
  kotlinc -script 05_jit_vs_aot.kt
==========================================================
WHAT IS JIT
JIT means Just In Time compilation.
Code is compiled while the app is running.
We use it in debug so development is faster.

WHAT IS AOT
AOT means Ahead Of Time compilation.
Code is compiled to optimized / native form
before the user runs the app. We use it in production.

HOW AOT IS CALLED
I do not call AOT() in Kotlin.
Gradle calls it on release:
  ./gradlew assembleRelease
assembleDebug is for development.

DIFFERENCE
JIT compiles at runtime for faster development.
AOT compiles before runtime for better startup and performance.
==========================================================
*/

fun main() {
    println("JIT = debug / development, compile at runtime")
    println("AOT = release APK, compile before the user runs the app")
}

