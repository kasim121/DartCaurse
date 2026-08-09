/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Extension means I can add new methods to an existing type without editing that original class.

For example, String is from Dart SDK. I cannot go inside String class and add my method.
But with extension, I can write extension Capital on String and add capital().
Then I call it like normal method: 'kasim'.capital().

Why this is useful: many times I need helper logic on String, DateTime, or Widget,
but I do not want utility class everywhere like Utils.capitalize(text).
Extension makes code readable and keeps helper close to the type.

I also understand limit: extension cannot add new fields/storage the same way as class members,
and if two extensions conflict, naming can become confusing.
So I use extension for clear reusable helpers, not for heavy business logic.

That shows I know both benefit and when not to overuse it."
==========================================================
*/

void main() {
  String s = "kasim";
  // input: "kasim"
  print(s.capital()); // output: Kasim
}

extension Capital on String {
  String capital() {
    return this[0].toUpperCase() + substring(1);
  }
}
