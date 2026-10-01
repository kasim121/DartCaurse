/*
==========================================================
HOW TO RUN
  swift 02_bool_char_string.swift
==========================================================
SPEAKING ANSWER

WHAT IS BOOL
Bool means true or false.

WHAT IS CHARACTER
Character means one character, like "K".

WHAT IS STRING
String means text. We can put a variable inside
the string using \\(name). That is string interpolation.

Triple quotes make a multi-line string.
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
