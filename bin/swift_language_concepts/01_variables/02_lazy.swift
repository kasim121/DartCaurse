/*
==========================================================
HOW TO RUN
  swift 02_lazy.swift
==========================================================
lazy var = computed once on first use.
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
