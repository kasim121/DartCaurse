/*
==========================================================
HOW TO RUN
  swift 01_if_switch.swift
==========================================================
if / else
switch must cover all cases.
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
