/*
==========================================================
HOW TO RUN
  ./run 02_lateinit_lazy.kt
==========================================================
SPEAKING ANSWER

WHAT IS LATEINIT
lateinit means I will assign the variable later,
but I must assign it before I use it.
It is only for var, and it cannot be null.

WHAT IS LAZY
lazy means the value is computed only on the first read,
and then it is saved. It is only for val.

DIFFERENCE
lateinit is "I will set it later".
lazy is "compute once when I first need it".
==========================================================
*/

class User {
    lateinit var token: String
}

fun main() {
    val user = User()
    user.token = "abc123"
    println(user.token)

    val pi: Double by lazy {
        println("computed once")
        3.14
    }
    println(pi)
    println(pi)
}
