/*
==========================================================
HOW TO RUN
  swift 02_loops.swift
==========================================================
SPEAKING ANSWER

WHAT IS A LOOP
A loop repeats code.

for-in       = repeat for a range or a list
while        = repeat while the condition is true
repeat-while = run once, then repeat while true

break stops the loop.
continue skips the current round and goes to the next.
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
