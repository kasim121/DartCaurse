/*
==========================================================
HOW TO RUN
  kotlinc -script singleton_pattern.kt
==========================================================
Singleton: only one instance in the whole app.
==========================================================
*/

object AppService {
    fun show() = println("one instance")
}

fun main() {
    AppService.show()
    AppService.show()
    println(AppService === AppService)
}

