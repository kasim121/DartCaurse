/*
==========================================================
HOW TO RUN
  kotlinc -script 03_bigint.kt
==========================================================
Int is for normal whole numbers.
BigInteger is for very large whole numbers
that do not fit in Int / Long.
==========================================================
*/

import java.math.BigInteger

fun main() {
    val maxLong = Long.MAX_VALUE
    println("max Long: $maxLong")

    val huge = BigInteger("123456789012345678901234567890")
    println("BigInteger: $huge")

    val a = BigInteger("999999999999999999999")
    val b = BigInteger.TWO
    println("a + b = ${a + b}")
    println("a * b = ${a * b}")
}

