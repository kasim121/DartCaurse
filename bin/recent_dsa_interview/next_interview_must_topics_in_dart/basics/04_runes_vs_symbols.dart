/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Runes are for Unicode characters like emoji.
Normal string length can be wrong for emoji,
so we use .runes to count real characters.

Symbol is just a name tag like #username.
We rarely use Symbol in normal Flutter apps.
Runes matter more for interview."
==========================================================

HOW THIS CAME IN PICTURE (from start)
==========================================================
1) Regular code: we use String every day
2) Problem: emoji is special — one emoji can take 2 units
3) So Dart gave us Runes → correct character count
4) Symbol is separate → used for reflection / name identity
   (not needed for normal app code)
==========================================================
*/

void main() {
  // =====================================================
  // PART 1: REGULAR STRING (normal code)
  // =====================================================
  String name = 'Kasim';
  print(name); // Kasim
  print(name.length); // 5  ← normal, works fine


  // =====================================================
  // PART 2: THE PROBLEM (why Runes came)
  // =====================================================
  // Emoji looks like 1 character, but String.length
  // counts UTF-16 units, not real characters.

  String emoji = '😀';

  // WITHOUT Runes (regular String)
  print(emoji.length); // 2  ← problem! looks wrong for interview
  // why? emoji uses 2 code units inside String

  // WITH Runes
  print(emoji.runes.length); // 1  ← correct: 1 real character
  // why? runes count Unicode code points (real characters)


  // =====================================================
  // PART 3: WITH vs WITHOUT (side by side)
  // =====================================================
  String text = 'Hi 👋';

  // WITHOUT runes — may break emoji
  print(text.length); // 5  (H i space + emoji as 2 units)

  // WITH runes — correct characters
  print(text.runes.length); // 4  (H, i, space, wave) ← better


  // =====================================================
  // PART 4: SYMBOL (separate topic — rare)
  // =====================================================
  // Symbol = a compile-time name tag
  // Regular code: we use String names
  String key1 = 'username';

  // Symbol style (advanced / reflection)
  Symbol key2 = #username;

  print(key1); // username
  print(key2); // Symbol("username")

  // WHY Symbol exists?
  // For dart:mirrors / reflection / code tools
  // NOT for normal Flutter UI code

  // Interview tip:
  // Focus on Runes (emoji problem).
  // Symbol = just know it is #name, rarely used.
}
