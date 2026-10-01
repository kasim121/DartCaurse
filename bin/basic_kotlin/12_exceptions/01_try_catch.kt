/*
==========================================================
HOW TO RUN
  ./run 01_try_catch.kt
==========================================================
SPEAKING ANSWER

WHAT IS TRY CATCH
try runs the code that may fail.
catch handles the error.
finally always runs.

throw stops the function with an error.

Interview:
"I put risky code in try, handle the error in catch,
and use finally for cleanup."
==========================================================
*/

fun main() {
    try {
        val n = "abc".toInt()
        println(n)
    } catch (e: NumberFormatException) {
        println("not a number")
    } finally {
        println("always")
    }
}
