/*
==========================================================
HOW TO RUN
  swift 02_guard.swift
==========================================================
guard let unwraps. If nil, we return early.
==========================================================
*/

func show(_ city: String?) {
    guard let c = city else {
        print("no city")
        return
    }
    print("city \(c)")
}

func main() {
    show(nil)
    show("Pune")
}

main()
