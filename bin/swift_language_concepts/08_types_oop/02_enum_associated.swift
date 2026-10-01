/*
==========================================================
HOW TO RUN
  swift 02_enum_associated.swift
==========================================================
enum can have associated values.
switch must handle every case.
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
