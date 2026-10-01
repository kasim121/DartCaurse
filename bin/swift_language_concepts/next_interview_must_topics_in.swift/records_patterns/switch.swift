/*
==========================================================
HOW TO RUN
  swift switch.swift
==========================================================
WHAT IS SWITCH
switch is Swift matching.
It must cover all cases.
==========================================================
*/

func label(_ n: Int) -> String {
    switch n {
    case 0: return "zero"
    case 1...9: return "small"
    default: return "big"
    }
}

func main() {
    print(label(0))
    print(label(5))
    print(label(20))
}

main()
