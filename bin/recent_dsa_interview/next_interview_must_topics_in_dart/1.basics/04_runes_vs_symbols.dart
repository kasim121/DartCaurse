/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Runes and Symbols are different topics, so I explain them separately.

First Runes. In Dart, String is based on UTF-16 units.
For normal English text, length looks correct.
But emoji can take more than one unit.
So '😀'.length can be 2, even if user sees one character.
That looks wrong in interview and in some text logic.
.runes gives Unicode code points, so emoji counts as 1 real character.
So Runes came because of Unicode and emoji correctness.

Symbol is different. Symbol is like a compile-time name tag, written as #username.
It is used more in reflection and advanced tooling.
In day-to-day Flutter UI, I rarely use Symbol.

So if interviewer asks, I focus more on Runes with emoji example,
and I clearly say Symbol is advanced and not common in normal app screens.
This shows I understand practical priority, not only definition."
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
