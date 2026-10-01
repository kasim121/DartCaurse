/*
==========================================================
HOW TO RUN
  swift 02_loops.swift
==========================================================
for-in, while, repeat-while
==========================================================
*/

func main() {
    for i in 1...3 { print("for \(i)") }

    var i = 1
    while i <= 2 {
        print("while \(i)")
        i += 1
    }

    var j = 1
    repeat {
        print("repeat \(j)")
        j += 1
    } while j <= 2
}

main()
