/*
HOW TO RUN: kotlinc -script reverse_string_words_in_sentence.kt
*/

fun main() {
    val sentence = "I love Kotlin"
    println(sentence.split(" ").reversed().joinToString(" "))
}

