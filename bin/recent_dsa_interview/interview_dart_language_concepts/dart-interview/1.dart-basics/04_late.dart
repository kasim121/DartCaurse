/*
LATE KEYWORD (INTERVIEW)

Speaking as:
"`late` means this variable is not null, but I’ll set it later — before I use it.
If I give it a value in the declaration, that code runs only when I first read it.
If I read it before assigning, I get LateInitializationError."

Definition:
late = non-nullable variable, initialized before first use (can be lazy).
*/

void main() {
  // 1) Assign later
  late String name;
  name = 'Kasim';
  print(name); // Kasim

  // 2) Lazy — runs only on first use
  late final String config = loadConfig();
  print(config); // loadConfig() runs here
  print(config); // uses saved value, does not run again
}

String loadConfig() {
  print('loading...');
  return 'debug=true';
}
