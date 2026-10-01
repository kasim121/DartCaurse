/*
==========================================================
HOW TO RUN
  swift 02_lazy.swift
==========================================================
SPEAKING ANSWER

WHAT IS LAZY
lazy var means the value is computed only on the first use,
and then it is saved.

We use lazy when the work is heavy, or when it needs
self after the object is created.

Interview:
"lazy is computed once when I first read it,
not when the object is created."
==========================================================
*/

class User {
    lazy var token: String = {
        print("computed once")
        return "abc123"
    }()
}

func main() {
    let u = User()
    print(u.token)
    print(u.token)
}

main()
