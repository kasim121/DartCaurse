/*
==========================================================
HOW TO RUN
  swift 01_access.swift
==========================================================
SPEAKING ANSWER

WHAT IS ACCESS CONTROL
Access control means who can see a type or a member.

private  = this file / this type
internal = this module (this is the default)
public   = other modules can use it

Interview:
"I keep balance private so outside code cannot change it.
I expose show() as the public way to read it."
==========================================================
*/

class Bank {
    private var balance = 1000
    func show() { print(balance) }
}

func main() {
    Bank().show()
    /* Bank().balance */
}

main()
