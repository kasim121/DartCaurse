/*
==========================================================
HOW TO RUN
  swift 02_guard.swift
==========================================================
SPEAKING ANSWER

WHAT IS GUARD
guard checks a condition. If it fails, we leave early.
guard let unwraps an optional. If it is nil, we return.
If it has a value, we keep using that value below.

DIFFERENCE
if let keeps the unwrapped value inside the if block.
guard let keeps the unwrapped value for the rest of the function.

Interview:
"I use guard to fail fast and keep the happy path clean."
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
