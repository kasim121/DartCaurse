/*
==========================================================
HOW TO RUN
  ./run 01_visibility.kt
==========================================================
SPEAKING ANSWER

WHAT IS VISIBILITY
Visibility means who can see a class or a member.

public    = everywhere (this is the default)
private   = only this file or this class
internal  = only this module
protected = this class and its children

Interview:
"I keep balance private so outside code cannot change it.
I expose show() as the public way to read it."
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
