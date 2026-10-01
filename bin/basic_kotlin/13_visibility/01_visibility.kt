/*
==========================================================
HOW TO RUN
  ./run 01_visibility.kt
==========================================================
public    = everywhere (default)
private   = this file / this class
internal  = this module
protected = class + child
==========================================================
*/

class Bank {
    private var balance = 1000
    fun show() = println(balance)
}

fun main() {
    Bank().show()
    /* Bank().balance */
}

