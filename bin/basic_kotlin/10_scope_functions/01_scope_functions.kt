/*
==========================================================
HOW TO RUN
  ./run 01_scope_functions.kt
==========================================================
SPEAKING ANSWER

WHAT ARE SCOPE FUNCTIONS
Scope functions run a block of code on an object.

let   = object is it, returns the last line. Used with ?.
apply = object is this, used to set properties, returns the object
also  = extra work, object is it, returns the object
run   = like let, but object is this
with  = with(obj) { } — object is this

Interview:
"I use let for null-safe work, apply to set fields,
and also for extra side work like logging."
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
