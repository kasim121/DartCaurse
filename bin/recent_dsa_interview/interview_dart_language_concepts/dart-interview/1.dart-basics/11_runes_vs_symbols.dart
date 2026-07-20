/*
Runes vs Symbols (INTERVIEW)

What it is:
- Runes: Unicode code points of a string (handles emoji, multi-byte chars).
- Symbol: compile-time constant identifier for reflection (#name).

Why it matters:
Strings in Dart are UTF-16 sequences; emoji/special chars may use multiple
code units. Runes give correct character-level iteration. Symbols are used
for mirrors/reflection and library-private identifiers.

Common Q&A:
- 'A'.runes → (65,) — Unicode code point of 'A'.
- '😀'.length may be 2 (UTF-16 units), but '😀'.runes.length is 1.
- String.fromCharCodes(runes) rebuilds a string from code points.
- Symbol('name') vs #name — #name is const and preferred.
- Symbols are rarely used in day-to-day Flutter; runes matter for i18n/emoji.
*/

void main() {
  // --- Runes: Unicode code points ---
  const text = 'A';
  print("'A' runes: ${text.runes}"); // (65,)

  const emoji = '😀';
  print("'😀' length (UTF-16 units): ${emoji.length}");
  print("'😀' runes length: ${emoji.runes.length}");
  print("'😀' runes: ${emoji.runes}");

  const mixed = 'Hi 👋';
  print('\nIterate by rune (correct for emoji):');
  for (final rune in mixed.runes) {
    print('  ${String.fromCharCode(rune)} → U+${rune.toRadixString(16).toUpperCase()}');
  }

  // --- Symbol: compile-time identifier ---
  const sym1 = #username;
  const sym2 = #username;
  const sym3 = #password;

  print('\nSymbol #username: $sym1');
  print('identical(#username, #username)? ${identical(sym1, sym2)}');
  print('identical(#username, #password)? ${identical(sym1, sym3)}');

  // --- Symbol use case: reflection / code generation ---
  print('\nSymbol toString: $sym1'); // Symbol("username")
  // Symbols are used in dart:mirrors, NoSuchMethod forwarding, and codegen.
}
