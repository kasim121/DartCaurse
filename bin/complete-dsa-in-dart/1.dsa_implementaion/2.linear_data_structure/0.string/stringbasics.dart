// STRING CONCEPTS IN DART (WITH DEFINITIONS + OUTPUT)

// Definition:
// A String is an immutable sequence of characters used to store text data.

void main() {
  String s = "hello world";

  // ===============================
  // 1. BASICS
  // Definition:
  // String is a collection of characters stored as a single unit.
  // ===============================
  print(s);                 // hello world
  print(s.length);          // 11
  print(s[0]);              // h

  // ===============================
  // 2. IMMUTABILITY
  // Definition:
  // Strings cannot be changed after creation. Any modification creates a new String.
  // ===============================
  String modified = "H${s.substring(1)}";
  print(modified);          // Hello world

  // ===============================
  // 3. STRING CREATION
  // Definition:
  // Strings can be created using single, double, or triple quotes.
  // ===============================
  String a = 'single';
  String b = "double";
  String c = '''multi-line
string''';

  print(a);                 // single
  print(b);                 // double
  print(c);                 // multi-line
                            // string

  // ===============================
  // 4. STRING INTERPOLATION
  // Definition:
  // Embedding variables or expressions inside a string using $ or ${}.
  // ===============================
  int age = 25;
  print("Age: $age");       // Age: 25
  print("Length: ${s.length}"); // Length: 11

  // ===============================
  // 5. CONCATENATION
  // Definition:
  // Combining two or more strings into one.
  // ===============================
  String concat = "Hello " "World";
  print(concat);            // Hello World

  // ===============================
  // 6. COMPARISON
  // Definition:
  // Checks if two strings have the same content.
  // ===============================
  print("abc" == "abc");    // true

  // ===============================
  // 7. TRAVERSAL
  // Definition:
  // Accessing each character one by one.
  // ===============================
  for (int i = 0; i < s.length; i++) {
    print(s[i]);            // h e l l o   w o r l d (line by line)
  }

  // ===============================
  // 8. SUBSTRING
  // Definition:
  // Extracting a portion of a string using start and end index.
  // ===============================
  print(s.substring(0, 5)); // hello

  // ===============================
  // 9. SPLIT & JOIN
  // Definition:
  // split(): converts string into list
  // join(): converts list back to string
  // ===============================
  List<String> chars = s.split('');
  print(chars);             // [h, e, l, l, o,  , w, o, r, l, d]

  print(chars.join());      // hello world

  // ===============================
  // 10. SEARCH METHODS
  // Definition:
  // Used to find or check presence of substring.
  // ===============================
  print(s.contains("hello")); // true
  print(s.startsWith("he"));  // true
  print(s.endsWith("ld"));    // true
  print(s.indexOf("o"));      // 4
  print(s.lastIndexOf("o"));  // 7

  // ===============================
  // 11. REPLACE
  // Definition:
  // Replaces part of string with another value.
  // ===============================
  print(s.replaceAll("l", "x")); // hexxo worxd

  // ===============================
  // 12. CASE CONVERSION
  // Definition:
  // Converts string to upper or lower case.
  // ===============================
  print(s.toUpperCase());   // HELLO WORLD
  print(s.toLowerCase());   // hello world

  // ===============================
  // 13. TRIM
  // Definition:
  // Removes unwanted spaces from string.
  // ===============================
  String spaced = "  hello  ";
  print(spaced.trim());     // hello
  print(spaced.trimLeft()); // hello  
  print(spaced.trimRight());//   hello

  // ===============================
  // 14. EMPTY CHECK
  // Definition:
  // Checks whether string is empty or not.
  // ===============================
  print(s.isEmpty);         // false
  print(s.isNotEmpty);      // true

  // ===============================
  // 15. CODE UNITS (ASCII / UNICODE)
  // Definition:
  // Numeric representation of characters.
  // ===============================
  print(s.codeUnitAt(0));   // 104
  print(s.runes);           // (104, 101, 108, 108, 111, 32, 119, 111, 114, 108, 100)

  // ===============================
  // 16. STRING → LIST
  // Definition:
  // Converts string into list of characters.
  // ===============================
  List<String> list = s.split('');
  print(list);              // [h, e, l, l, o,  , w, o, r, l, d]

  // ===============================
  // 17. LIST → STRING
  // Definition:
  // Converts list of characters back to string.
  // ===============================
  print(list.join());       // hello world

  // ===============================
  // 18. STRINGBUFFER
  // Definition:
  // Efficient way to build strings (avoids multiple object creation).
  // ===============================
  StringBuffer buffer = StringBuffer();

  buffer.write("Hello");
  buffer.write(" ");
  buffer.write("World");

  print(buffer.toString()); // Hello World

  // ===============================
  // 19. RAW STRING
  // Definition:
  // Treats special characters as normal text (no escape sequences).
  // ===============================
  String raw = r"Hello \n World";
  print(raw);               // Hello \n World

  // ===============================
  // 20. NULL SAFETY
  // Definition:
  // A variable that can hold null value using '?'.
  // ===============================
  String? nullable;
  print(nullable);          // null

  nullable = "Now not null";
  print(nullable);          // Now not null
}