/*
==========================================================
HOW TO RUN
  swift 01_throws.swift
==========================================================
SPEAKING ANSWER

WHAT IS THROWS
throws means a function can fail with an error.

try runs that function.
do / catch handles the error.
guard + throw is a common way to fail early.

Interview:
"I mark the function throws, call it with try,
and catch the error in do-catch."
==========================================================
*/

enum AppError: Error {
    case bad
}

func parse(_ s: String) throws -> Int {
    guard let n = Int(s) else { throw AppError.bad }
    return n
}

func main() {
    do {
        print(try parse("10"))
        print(try parse("abc"))
    } catch {
        print("not a number")
    }
}

main()
