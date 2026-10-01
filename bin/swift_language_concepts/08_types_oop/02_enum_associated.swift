/*
==========================================================
HOW TO RUN
  swift 02_enum_associated.swift
==========================================================
SPEAKING ANSWER

WHAT IS AN ENUM
An enum is a fixed set of cases.

WHAT IS AN ASSOCIATED VALUE
An associated value lets a case carry extra data,
like ok("done") or fail("error").

switch must handle every case.

Interview:
"I use enum with associated values for result types,
and switch to handle each case."
==========================================================
*/

enum Result {
    case ok(String)
    case fail(String)
}

func main() {
    let r = Result.ok("done")
    switch r {
    case .ok(let v): print(v)
    case .fail(let e): print(e)
    }
}

main()
