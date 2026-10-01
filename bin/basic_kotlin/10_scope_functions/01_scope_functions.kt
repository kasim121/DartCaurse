/*
==========================================================
HOW TO RUN
  ./run 01_scope_functions.kt
==========================================================
let   = run on a value, it is the object, returns last line
apply = set properties, returns the object
also  = extra work, returns the object
run   = like let, this is the object
with  = with(obj) { }
==========================================================
*/

class User {
    var name = ""
    var age = 0
}

fun main() {
    val city: String? = "Pune"
    city?.let { println("let $it") }

    val u = User().apply {
        name = "Kasim"
        age = 30
    }
    println("${u.name} ${u.age}")

    u.also { println("also ${it.name}") }
}

