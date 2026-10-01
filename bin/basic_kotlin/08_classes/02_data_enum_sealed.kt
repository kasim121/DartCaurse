/*
==========================================================
HOW TO RUN
  ./run 02_data_enum_sealed.kt
==========================================================
data class = data + copy + equals
enum class = fixed names
sealed class = limited child types, used with when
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

