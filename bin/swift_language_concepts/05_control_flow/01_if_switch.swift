/*
==========================================================
HOW TO RUN
  swift 01_if_switch.swift
==========================================================
SPEAKING ANSWER

WHAT IS IF
if is a condition. If it is true, we run that block.
Otherwise we run else.

WHAT IS SWITCH
switch matches a value against cases.
In Swift, switch must cover every case,
so we use default when needed.

DIFFERENCE
if is for true or false.
switch is for many cases in one place.
==========================================================
*/

func main() {
    let n = 7
    if n % 2 == 0 {
        print("even")
    } else {
        print("odd")
    }

    switch n {
    case 0: print("zero")
    case 1...9: print("small")
    default: print("big")
    }
}

main()
