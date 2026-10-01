/*
==========================================================
HOW TO RUN
  swift 02_bool_char_string.swift
==========================================================
Bool, Character, String
\\(name) is interpolation.
==========================================================
*/

func main() {
    let ok: Bool = true
    let letter: Character = "K"
    let name: String = "Kasim"
    let multi = """
    line one
    line two
    """
    print("\(ok) \(letter) Hello \(name)")
    print(multi)
}

main()
