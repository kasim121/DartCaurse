/*
==========================================================
HOW TO RUN
  ./run 02_boolean_char_string.kt
==========================================================
SPEAKING ANSWER

WHAT IS BOOLEAN
Boolean means true or false.

WHAT IS CHAR
Char means one character, like 'K'.

WHAT IS STRING
String means text. We can put a variable inside
the string using $name. That is string interpolation.

Triple quotes make a multi-line string.
==========================================================
*/

fun main() {
    val ok: Boolean = true
    val letter: Char = 'K'
    val name: String = "Kasim"
    val raw = """
        line one
        line two
    """.trimIndent()
    println("$ok $letter Hello $name")
    println(raw)
}
