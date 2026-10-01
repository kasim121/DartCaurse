/*
==========================================================
HOW TO RUN
  ./run 02_data_enum_sealed.kt
==========================================================
SPEAKING ANSWER

WHAT IS A DATA CLASS
A data class is for holding data.
Kotlin gives equals, toString, and copy automatically.

WHAT IS AN ENUM CLASS
An enum class is a fixed set of names,
like LOADING, SUCCESS, ERROR.

WHAT IS A SEALED CLASS
A sealed class has a limited set of child types.
when can handle all of them, so we do not miss a case.

Interview:
"data class for models, enum for fixed states,
sealed class for result types with when."
==========================================================
*/

data class User(val name: String, val age: Int)

enum class Status { LOADING, SUCCESS, ERROR }

sealed class Result
class Ok(val value: String) : Result()
class Fail(val error: String) : Result()

fun main() {
    println(User("Kasim", 30).copy(age = 31))
    println(Status.SUCCESS)

    val r: Result = Ok("done")
    val text = when (r) {
        is Ok -> r.value
        is Fail -> r.error
    }
    println(text)
}
