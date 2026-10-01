/*
==========================================================
HOW TO RUN
  ./run 02_lateinit_lazy.kt
==========================================================
lateinit = I will assign later, before use. Only var, not null.
lazy     = computed once on first read. Only val.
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

