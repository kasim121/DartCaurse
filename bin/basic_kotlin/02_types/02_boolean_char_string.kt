/*
==========================================================
HOW TO RUN
  ./run 02_boolean_char_string.kt
==========================================================
Boolean = true / false
Char    = one character
String  = text. $name is interpolation.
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

